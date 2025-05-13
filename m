From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/34] git-bug-migration: modernize, cleanup
Date: Tue, 13 May 2025 06:13:23 +0000
Message-ID: <406679.patch.24f87c9acbbc@nixpkgs.nixlore.dev>
In-Reply-To: <406679@nixpkgs.nixlore.dev>
References: <406679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406679/commits/24f87c9acbbc013dd19c48e0f92f63b1cdf16d8c
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-bug-migration/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gi/git-bug-migration/package.nix b/pkgs/by-name/gi/git-bug-migration/package.nix
index 4adcc8293f88..3763646a156d 100644
--- a/pkgs/by-name/gi/git-bug-migration/package.nix
+++ b/pkgs/by-name/gi/git-bug-migration/package.nix
@@ -4,14 +4,14 @@
   fetchFromGitHub,
   gitMinimal,
 }:
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "git-bug-migration";
   version = "0.3.4";
 
   src = fetchFromGitHub {
     owner = "MichaelMure";
     repo = "git-bug-migration";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-IOBgrU3C0ZHD2wx9LRVgKEJzDlUj6z2UXlHGU3tdTdQ=";
   };
 
@@ -20,8 +20,8 @@ buildGoModule rec {
   nativeCheckInputs = [ gitMinimal ];
 
   ldflags = [
-    "-X main.GitExactTag=${version}"
-    "-X main.GitLastTag=${version}"
+    "-X main.GitExactTag=${finalAttrs.version}"
+    "-X main.GitLastTag=${finalAttrs.version}"
   ];
 
   preCheck = ''
@@ -30,14 +30,14 @@ buildGoModule rec {
     git config --global user.email 'nobody@localhost'
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Tool for upgrading repositories using git-bug to new versions";
     homepage = "https://github.com/MichaelMure/git-bug-migration";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
       DeeUnderscore
       sudoforge
     ];
     mainProgram = "git-bug-migration";
   };
-}
+})
