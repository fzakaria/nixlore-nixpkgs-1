From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] fakechroot: fix cross / strictDeps build
Date: Sat, 18 Jan 2025 19:17:03 +0000
Message-ID: <374868.patch.40a67a9b8d65@nixpkgs.nixlore.dev>
In-Reply-To: <374868@nixpkgs.nixlore.dev>
References: <374868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374868/commits/40a67a9b8d65af23054c7fa483a3291237a69e40
X-GitHub-Login: jrhahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fakechroot/package.nix | 30 +++++++++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/fakechroot/package.nix b/pkgs/by-name/fa/fakechroot/package.nix
index cb24c0c7816f..b129887ee346 100644
--- a/pkgs/by-name/fa/fakechroot/package.nix
+++ b/pkgs/by-name/fa/fakechroot/package.nix
@@ -4,6 +4,9 @@
   fetchFromGitHub,
   fetchpatch,
   autoreconfHook,
+  bash,
+  buildPackages,
+  coreutils,
   nixosTests,
   perl,
 }:
@@ -54,8 +57,29 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  postPatch = ''
+    for f in scripts/*; do
+      substituteInPlace $f \
+        --replace-quiet "@SHELL@" "${lib.getExe bash}" \
+        --replace-quiet "@CHROOT@" "${lib.getExe' coreutils "chroot"}" \
+        --replace-quiet "@ECHO@" "${lib.getExe' coreutils "echo"}" \
+        --replace-quiet "@ENV@" "${lib.getExe' coreutils "env"}" \
+        --replace-quiet "@MKFIFO@" "${lib.getExe' coreutils "mkfifo"}" \
+        --replace-quiet "@SEQ@" "${lib.getExe' coreutils "seq"}"
+    done
+  '';
+
   nativeBuildInputs = [ autoreconfHook ];
-  buildInputs = [ perl ];
+
+  buildInputs = [
+    bash
+    perl
+  ];
+
+  configureFlags = [
+    # pass in correct pod2man when cross-compiling
+    "ac_cv_path_POD2MAN=${lib.getExe' buildPackages.perl "pod2man"}"
+  ];
 
   passthru = {
     tests = {
@@ -64,6 +88,10 @@ stdenv.mkDerivation rec {
     };
   };
 
+  preFixup = ''
+    patchShebangs --host $out/bin
+  '';
+
   meta = with lib; {
     homepage = "https://github.com/dex4er/fakechroot";
     description = "Give a fake chroot environment through LD_PRELOAD";
