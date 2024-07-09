From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/git: Install git by default
Date: Tue, 09 Jul 2024 19:44:22 +0000
Message-ID: <325925.patch.edca36c84e15@nixpkgs.nixlore.dev>
In-Reply-To: <325925@nixpkgs.nixlore.dev>
References: <325925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325925/commits/edca36c84e1516037bc64ad502339224934a9812
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/git.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/git.nix b/nixos/modules/programs/git.nix
index e4f6ce937f04..02bbd32b5303 100644
--- a/nixos/modules/programs/git.nix
+++ b/nixos/modules/programs/git.nix
@@ -7,7 +7,9 @@ in
 {
   options = {
     programs.git = {
-      enable = lib.mkEnableOption "git, a distributed version control system";
+      enable = lib.mkEnableOption "git, a distributed version control system" // {
+        default = true;
+      };
 
       package = lib.mkPackageOption pkgs "git" {
         example = "gitFull";
