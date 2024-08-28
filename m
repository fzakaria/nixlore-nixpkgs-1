From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mkCapsule: init builder
Date: Wed, 28 Aug 2024 18:23:40 +0000
Message-ID: <337995.patch.7e1488f3ca0b@nixpkgs.nixlore.dev>
In-Reply-To: <337995@nixpkgs.nixlore.dev>
References: <337995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337995/commits/7e1488f3ca0b30ce59e384d17ddfc98d0186796c
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcapsule/mkCapsule.nix | 65 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/li/libcapsule/mkCapsule.nix

diff --git a/pkgs/by-name/li/libcapsule/mkCapsule.nix b/pkgs/by-name/li/libcapsule/mkCapsule.nix
new file mode 100644
index 000000000000..e9e05a0b1868
--- /dev/null
+++ b/pkgs/by-name/li/libcapsule/mkCapsule.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  runCommand,
+  autoreconfHook,
+  autoconf,
+  automake,
+  getopt,
+  pkg-config,
+  libcapsule,
+  libtool,
+}:
+
+{
+  pname,
+  dependencies,
+  objects,
+  meta ? {},
+}@args:
+
+stdenv.mkDerivation (finalAttrs: {
+  inherit pname;
+  inherit (libcapsule) version;
+
+  outputs = [ "out" "dev" ];
+
+  src = runCommand "${pname}-src" {
+    nativeBuildInputs = [
+      autoconf
+      automake
+      libtool
+      pkg-config
+    ];
+    buildInputs = [
+      libcapsule
+    ];
+    LD_LIBRARY_PATH = lib.makeLibraryPath dependencies;
+  } ''
+    capsule-init-project --destination=$out --package-name=${pname} --runtime-tree="/" ${lib.concatStringsSep " " objects}
+  '';
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    getopt
+  ];
+  buildInputs = [
+    libcapsule
+  ];
+
+  # Do hacky stuff to pull dev outputs from dependencies that have them
+  postInstall = ''
+    mkdir -p $dev/include $dev/lib/pkgconfig
+  '' + (lib.concatStringsSep "\n" (builtins.map (dep: ''
+    cp -r ${dep.dev}/include/. $dev/include/
+    for pc in $(find ${dep.dev}/lib/pkgconfig -printf "%P\n"); do
+      cat "${dep.dev}/lib/pkgconfig/$pc" | sed "s|${dep}|$out|g" | sed "s|${dep.dev}|$dev|g" > $dev/lib/pkgconfig/$pc
+    done
+  '') (builtins.filter (dep: builtins.hasAttr "dev" dep) dependencies)));
+
+  meta = {
+    description = "libcapsule-wrapped ${lib.concatStringsSep ", " objects}";
+    license = lib.licenses.gpl3Plus;
+  } // meta;
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6215f373cde0..9250a6a6ae22 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10093,6 +10093,8 @@ with pkgs;
     faslExt = "fas";
   };
 
+  mkCapsule = callPackage ../../pkgs/by-name/li/libcapsule/mkCapsule.nix { };
+
   # Steel Bank Common Lisp
   sbcl_2_4_6 = wrapLisp {
     pkg = callPackage ../development/compilers/sbcl { version = "2.4.6"; };
