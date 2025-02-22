From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] git-gone: remove with lib
Date: Sat, 22 Feb 2025 01:35:56 +0000
Message-ID: <384103.patch.6403ffca45ba@nixpkgs.nixlore.dev>
In-Reply-To: <384103@nixpkgs.nixlore.dev>
References: <384103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384103/commits/6403ffca45bab2e7c6eeced6a85b6694c7fd26f4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/git-gone/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/git-gone/default.nix b/pkgs/applications/version-management/git-gone/default.nix
index 8d3f634cee2c..b6b1636aa91d 100644
--- a/pkgs/applications/version-management/git-gone/default.nix
+++ b/pkgs/applications/version-management/git-gone/default.nix
@@ -29,12 +29,12 @@ rustPlatform.buildRustPackage rec {
     installManPage git-gone.1
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Cleanup stale Git branches of merge requests";
     homepage = "https://github.com/swsnr/git-gone";
     changelog = "https://github.com/swsnr/git-gone/raw/v${version}/CHANGELOG.md";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
       cafkafk
       matthiasbeyer
     ];
