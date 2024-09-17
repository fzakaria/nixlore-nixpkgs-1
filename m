From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] openjdk: remove unused bootstrap files
Date: Tue, 17 Sep 2024 21:39:43 +0000
Message-ID: <342653.patch.adf045901d34@nixpkgs.nixlore.dev>
In-Reply-To: <342653@nixpkgs.nixlore.dev>
References: <342653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342653/commits/adf045901d3448b3d36503628d5ae8c933cef836
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These will still be available in the Git history if anyone wants to
try resurrecting a source‐based OpenJDK bootstrap in the future. In
the meantime they’re just confusing to have around unreferenced.
---
 .../compilers/openjdk/bootstrap.nix           | 40 -------------------
 .../compilers/openjdk/make-bootstrap.nix      | 31 --------------
 2 files changed, 71 deletions(-)
 delete mode 100644 pkgs/development/compilers/openjdk/bootstrap.nix
 delete mode 100644 pkgs/development/compilers/openjdk/make-bootstrap.nix

diff --git a/pkgs/development/compilers/openjdk/bootstrap.nix b/pkgs/development/compilers/openjdk/bootstrap.nix
deleted file mode 100644
index e58888cc9ed8..000000000000
--- a/pkgs/development/compilers/openjdk/bootstrap.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ stdenv
-, runCommand, fetchurl, zlib
-
-, version
-}:
-
-assert stdenv.hostPlatform.libc == "glibc";
-
-let
-  fetchboot = version: arch: sha256: fetchurl {
-    name = "openjdk${version}-bootstrap-${arch}-linux.tar.xz";
-    url  = "http://tarballs.nixos.org/openjdk/2018-03-31/${version}/${arch}-linux.tar.xz";
-    inherit sha256;
-  };
-
-  src = if stdenv.hostPlatform.system == "x86_64-linux" then
-    (if version == "10"    then fetchboot "10" "x86_64" "08085fsxc1qhqiv3yi38w8lrg3vm7s0m2yvnwr1c92v019806yq2"
-    else if version == "8" then fetchboot "8"  "x86_64" "18zqx6jhm3lizn9hh6ryyqc9dz3i96pwaz8f6nxfllk70qi5gvks"
-    else throw "No bootstrap jdk for version ${version}")
-  else if stdenv.hostPlatform.system == "i686-linux" then
-    (if version == "10"    then fetchboot "10" "i686" "1blb9gyzp8gfyggxvggqgpcgfcyi00ndnnskipwgdm031qva94p7"
-    else if version == "8" then fetchboot "8"  "i686" "1yx04xh8bqz7amg12d13rw5vwa008rav59mxjw1b9s6ynkvfgqq9"
-    else throw "No bootstrap for version")
-  else throw "No bootstrap jdk for system ${stdenv.hostPlatform.system}";
-
-  bootstrap = runCommand "openjdk-bootstrap" {
-    passthru.home = "${bootstrap}/lib/openjdk";
-  } ''
-    tar xvf ${src}
-    mv openjdk-bootstrap $out
-
-    LIBDIRS="$(find $out -name \*.so\* -exec dirname {} \; | sort | uniq | tr '\n' ':')"
-
-    find "$out" -type f -print0 | while IFS= read -r -d "" elf; do
-      isELF "$elf" || continue
-      patchelf --set-interpreter $(cat "${stdenv.cc}/nix-support/dynamic-linker") "$elf" || true
-      patchelf --set-rpath "${stdenv.cc.libc}/lib:${stdenv.cc.cc.lib}/lib:${zlib}/lib:$LIBDIRS" "$elf" || true
-    done
-  '';
-in bootstrap
diff --git a/pkgs/development/compilers/openjdk/make-bootstrap.nix b/pkgs/development/compilers/openjdk/make-bootstrap.nix
deleted file mode 100644
index aac54417e2a8..000000000000
--- a/pkgs/development/compilers/openjdk/make-bootstrap.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ runCommand, openjdk, nukeReferences }:
-
-runCommand "${openjdk.name}-bootstrap.tar.xz" {} ''
-  mkdir -pv openjdk-bootstrap/lib
-
-  # Do a deep copy of the openjdk
-  cp -vrL ${openjdk.home} openjdk-bootstrap/lib
-
-  # Includes are needed for building the native jvm
-  cp -vrL ${openjdk}/include openjdk-bootstrap
-
-  # The binaries are actually stored in the openjdk lib
-  ln -sv lib/openjdk/bin openjdk-bootstrap/bin
-  find . -name libjli.so
-  (cd openjdk-bootstrap/lib; find . -name libjli.so -exec ln -sfv {} libjli.so \;)
-
-  chmod -R +w openjdk-bootstrap
-
-  # Remove components we don't need
-  find openjdk-bootstrap -name \*.diz -exec rm {} \;
-  find openjdk-bootstrap -name \*.ttf -exec rm {} \;
-  find openjdk-bootstrap -name \*.gif -exec rm {} \;
-  find openjdk-bootstrap -name src.zip -exec rm {} \;
-  rm -rf openjdk-bootstrap/lib/openjdk/jre/bin
-
-  # Remove all of the references to the native nix store
-  find openjdk-bootstrap -print0 | xargs -0 ${nukeReferences}/bin/nuke-refs
-
-  # Create the output tarball
-  tar cv openjdk-bootstrap | xz > $out
-''
