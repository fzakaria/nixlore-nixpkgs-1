From: "Jan Kremer" <mail@jankremer.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prettier-plugin-go-template: fix install script
Date: Thu, 17 Oct 2024 17:36:42 +0000
Message-ID: <349332.patch.369636698926@nixpkgs.nixlore.dev>
In-Reply-To: <349332@nixpkgs.nixlore.dev>
References: <349332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349332/commits/3696366989265ae4a36848ca177e993c51dcd697
X-GitHub-Login: jukremer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/prettier-plugin-go-template/package.nix        | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prettier-plugin-go-template/package.nix b/pkgs/by-name/pr/prettier-plugin-go-template/package.nix
index 79161f56c481..02edecce4a52 100644
--- a/pkgs/by-name/pr/prettier-plugin-go-template/package.nix
+++ b/pkgs/by-name/pr/prettier-plugin-go-template/package.nix
@@ -6,7 +6,7 @@
 
 buildNpmPackage rec {
   pname = "prettier-plugin-go-template";
-  version = "0-unstable-2023-07-26";
+  version = "0.0.15-unstable-2023-07-26";
 
   src = fetchFromGitHub {
     owner = "NiklasPor";
@@ -17,6 +17,15 @@ buildNpmPackage rec {
 
   npmDepsHash = "sha256-PpJnVZFRxpUHux2jIBDtyBS4qNo6IJY4kwTAq6stEVQ=";
 
+  dontNpmPrune = true;
+
+  # Fixes error: Cannot find module 'prettier'
+  postInstall = ''
+    pushd "$nodeModulesPath"
+    find -mindepth 1 -maxdepth 1 -type d -print0 | grep --null-data -Exv "\./(ulid|prettier)" | xargs -0 rm -rfv
+    popd
+  '';
+
   meta = {
     description = "Fixes prettier formatting for go templates";
     mainProgram = "prettier-plugin-go-template";
