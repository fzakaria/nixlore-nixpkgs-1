From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] vsmartcard-pcsc-relay: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 08:54:52 +0000
Message-ID: <601201.patch.58a6b4fa8b38@nixpkgs.nixlore.dev>
In-Reply-To: <601201@nixpkgs.nixlore.dev>
References: <601201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601201/commits/58a6b4fa8b380f5e00e9629759d60d9f5a1efca5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vs/vsmartcard-pcsc-relay/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/vs/vsmartcard-pcsc-relay/package.nix b/pkgs/by-name/vs/vsmartcard-pcsc-relay/package.nix
index db046be77a24..7e7c8002faf9 100644
--- a/pkgs/by-name/vs/vsmartcard-pcsc-relay/package.nix
+++ b/pkgs/by-name/vs/vsmartcard-pcsc-relay/package.nix
@@ -19,17 +19,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/pcsc-relay";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
     libtool
     pkg-config
     help2man
-  ];
-
-  buildInputs = [
-    pcsclite
-    libnfc
     gengetopt
+    # AM_PATH_PYTHON in configure
     (python3.withPackages (
       pp: with pp; [
         pyscard
@@ -41,6 +40,11 @@ stdenv.mkDerivation (finalAttrs: {
     ))
   ];
 
+  buildInputs = [
+    pcsclite
+    libnfc
+  ];
+
   meta = {
     description = "Relays a smart card using an contact-less interface";
     homepage = "https://frankmorgner.github.io/vsmartcard/pcsc-relay/README.html";
