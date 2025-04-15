From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gotop: use writableTmpDirAsHomeHook and finalAttrs pattern
Date: Tue, 15 Apr 2025 16:14:47 +0000
Message-ID: <398900.patch.def5bfa84b3a@nixpkgs.nixlore.dev>
In-Reply-To: <398900@nixpkgs.nixlore.dev>
References: <398900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398900/commits/def5bfa84b3affd2f67cf1b619fef1fe2431ca6a
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/gotop/default.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/system/gotop/default.nix b/pkgs/tools/system/gotop/default.nix
index 3c220cf9fd05..e0c1ffffa372 100644
--- a/pkgs/tools/system/gotop/default.nix
+++ b/pkgs/tools/system/gotop/default.nix
@@ -5,9 +5,10 @@
   fetchFromGitHub,
   installShellFiles,
   IOKit,
+  writableTmpDirAsHomeHook,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "gotop";
   version = "4.2.0";
 
@@ -18,8 +19,8 @@ buildGoModule rec {
 
   src = fetchFromGitHub {
     owner = "xxxserxxx";
-    repo = pname;
-    rev = "v${version}";
+    repo = "gotop";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-W7a3QnSIR95N88RqU2sr6oEDSqOXVfAwacPvS219+1Y=";
   };
 
@@ -29,16 +30,14 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X main.Version=v${version}"
+    "-X main.Version=v${finalAttrs.version}"
   ];
 
   nativeBuildInputs = [ installShellFiles ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ IOKit ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   postInstall = ''
     $out/bin/gotop --create-manpage > gotop.1
@@ -48,9 +47,9 @@ buildGoModule rec {
   meta = with lib; {
     description = "Terminal based graphical activity monitor inspired by gtop and vtop";
     homepage = "https://github.com/xxxserxxx/gotop";
-    changelog = "https://github.com/xxxserxxx/gotop/raw/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/xxxserxxx/gotop/raw/v${finalAttrs.version}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = [ maintainers.magnetophon ];
     mainProgram = "gotop";
   };
-}
+})
