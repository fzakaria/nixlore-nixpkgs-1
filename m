From: "David Morgan" <djm_uk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wcurl: 2024.07.10 -> 2024.12.08
Date: Mon, 09 Dec 2024 12:58:38 +0000
Message-ID: <363562.patch.8453586bb3bf@nixpkgs.nixlore.dev>
In-Reply-To: <363562@nixpkgs.nixlore.dev>
References: <363562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363562/commits/8453586bb3bfc9245fdbcabf92909c0d5cccc23d
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wc/wcurl/package.nix | 34 +++++++++++++++++++++++--------
 1 file changed, 25 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/wc/wcurl/package.nix b/pkgs/by-name/wc/wcurl/package.nix
index 381279883d0c..d855a029e378 100644
--- a/pkgs/by-name/wc/wcurl/package.nix
+++ b/pkgs/by-name/wc/wcurl/package.nix
@@ -1,28 +1,33 @@
 {
   stdenvNoCC,
   lib,
+  coreutils,
   curl,
-  fetchFromGitLab,
+  fetchFromGitHub,
+  gnused,
   installShellFiles,
   nix-update-script,
+  makeBinaryWrapper,
   shunit2,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "wcurl";
-  version = "2024.07.10";
+  version = "2024.12.08";
 
-  src = fetchFromGitLab {
-    domain = "salsa.debian.org";
-    owner = "debian";
+  src = fetchFromGitHub {
+    owner = "curl";
     repo = "wcurl";
-    rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-FYkG74uoXFNYT7tszDcdCPQCEG3ePOFBUgIUYpsAzb8=";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-X6v03oYb/n9ALJXpx5HQojths7tv1rEftGUiQElv7aY=";
   };
 
   strictDeps = true;
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    makeBinaryWrapper
+  ];
 
   nativeCheckInputs = [ shunit2 ];
 
@@ -52,10 +57,21 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  postFixup = ''
+    wrapProgram $out/bin/wcurl \
+      --inherit-argv0 \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          gnused
+        ]
+      }
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    homepage = "https://salsa.debian.org/debian/wcurl";
+    homepage = "https://curl.se/wcurl";
     description = "Simple wrapper around curl to easily download files";
     mainProgram = "wcurl";
     license = lib.licenses.curl;
