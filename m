From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] swww: cleanup
Date: Sat, 16 Mar 2024 13:53:00 +0000
Message-ID: <296423.patch.81c6ae3aceb6@nixpkgs.nixlore.dev>
In-Reply-To: <296423@nixpkgs.nixlore.dev>
References: <296423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296423/commits/81c6ae3aceb65efa16ebd1338a4329412b5e1155
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swww/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sw/swww/package.nix b/pkgs/by-name/sw/swww/package.nix
index 9973e6b2fb69..cf9b878a506d 100644
--- a/pkgs/by-name/sw/swww/package.nix
+++ b/pkgs/by-name/sw/swww/package.nix
@@ -14,12 +14,12 @@ rustPlatform.buildRustPackage rec {
 
   src = fetchFromGitHub {
     owner = "LGFae";
-    repo = pname;
+    repo = "swww";
     rev = "refs/tags/v${version}";
     hash = "sha256-n7YdUmIZGu7W7cX6OvVW+wbkKjFvont4hEAhZXYDQd8=";
   };
 
-  cargoSha256 = "sha256-lZC71M3lbsI+itMydAp5VCz0cpSHo/FpkQFC1NlN4DU=";
+  cargoHash = "sha256-lZC71M3lbsI+itMydAp5VCz0cpSHo/FpkQFC1NlN4DU=";
 
   buildInputs = [
     lz4
@@ -42,9 +42,9 @@ rustPlatform.buildRustPackage rec {
     done
 
     installShellCompletion --cmd swww \
-      --bash <(cat completions/swww.bash) \
-      --fish <(cat completions/swww.fish) \
-      --zsh <(cat completions/_swww)
+      --bash completions/swww.bash \
+      --fish completions/swww.fish \
+      --zsh completions/_swww
   '';
 
   meta = with lib; {
