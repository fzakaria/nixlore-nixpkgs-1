From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] overrideLibcxx: drop
Date: Tue, 15 Apr 2025 00:41:37 +0000
Message-ID: <398727.patch.22455076d7b3@nixpkgs.nixlore.dev>
In-Reply-To: <398727@nixpkgs.nixlore.dev>
References: <398727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398727/commits/22455076d7b361937528750e996dd34acc6243f4
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We now use the latest SDK’s libc++ headers, and longer have Clang
versions old enough for version compatibility to be a concern.
---
 pkgs/stdenv/adapters.nix   | 44 --------------------------------------
 pkgs/top-level/aliases.nix |  1 +
 2 files changed, 1 insertion(+), 44 deletions(-)

diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index fcfc01d7f890..255ff6a68889 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -67,50 +67,6 @@ rec {
       extraBuildInputs = (prev.extraBuildInputs or [ ]) ++ pkgs;
     });
 
-  # Override the libc++ dynamic library used in the stdenv to use the one from the platform’s
-  # default stdenv. This allows building packages and linking dependencies with different
-  # compiler versions while still using the same libc++ implementation for compatibility.
-  #
-  # Note that this adapter still uses the headers from the new stdenv’s libc++. This is necessary
-  # because older compilers may not be able to parse the headers from the default stdenv’s libc++.
-  overrideLibcxx =
-    stdenv:
-    assert stdenv.cc.libcxx != null;
-    assert pkgs.stdenv.cc.libcxx != null;
-    # only unified libcxx / libcxxabi stdenv's are supported
-    assert lib.versionAtLeast pkgs.stdenv.cc.libcxx.version "12";
-    assert lib.versionAtLeast stdenv.cc.libcxx.version "12";
-    let
-      llvmLibcxxVersion = lib.getVersion llvmLibcxx;
-
-      stdenvLibcxx = pkgs.stdenv.cc.libcxx;
-      llvmLibcxx = stdenv.cc.libcxx;
-
-      libcxx =
-        pkgs.runCommand "${stdenvLibcxx.name}-${llvmLibcxxVersion}"
-          {
-            outputs = [
-              "out"
-              "dev"
-            ];
-            isLLVM = true;
-          }
-          ''
-            mkdir -p "$dev/nix-support"
-            ln -s '${stdenvLibcxx}' "$out"
-            echo '${stdenvLibcxx}' > "$dev/nix-support/propagated-build-inputs"
-            ln -s '${lib.getDev llvmLibcxx}/include' "$dev/include"
-          '';
-    in
-    overrideCC stdenv (
-      stdenv.cc.override {
-        inherit libcxx;
-        extraPackages = [
-          pkgs.buildPackages.targetPackages."llvmPackages_${lib.versions.major llvmLibcxxVersion}".compiler-rt
-        ];
-      }
-    );
-
   # Override the setup script of stdenv.  Useful for testing new
   # versions of the setup script without causing a rebuild of
   # everything.
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2c41954b72aa..e3306ad583ac 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1911,6 +1911,7 @@ mapAliases {
   oraclejdk11 = throw "All Oracle JDKs and JREs were dropped due to being unmaintained and heavily insecure. OpenJDK provides compatible replacements for JDKs and JREs."; # Added 2024-11-01
   OSCAR = oscar; # Added 2024-06-12
   osxfuse = throw "'osxfuse' has been renamed to/replaced by 'macfuse-stubs'"; # Converted to throw 2024-10-17
+  overrideLibcxx = "overrideLibcxx has beeen removed, as it was no longer used and Darwin now uses libc++ from the latest SDK; see the Nixpkgs 25.11 release notes for details"; # Added 2025-09-15
   overrideSDK = "overrideSDK has been removed as it was a legacy compatibility stub. See <https://nixos.org/manual/nixpkgs/stable/#sec-darwin-legacy-frameworks-overrides> for migration instructions"; # Added 2025-08-04
   ovn-lts = throw "ovn-lts has been removed. Please use the latest version available under ovn"; # Added 2024-08-24
   oxygen-icons5 = throw ''
