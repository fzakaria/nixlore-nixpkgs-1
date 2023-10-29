From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] thud: add passthru.updateScript
Date: Sun, 29 Oct 2023 23:12:07 +0000
Message-ID: <264258.patch.e9b4856537bf@nixpkgs.nixlore.dev>
In-Reply-To: <264258@nixpkgs.nixlore.dev>
References: <264258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264258/commits/e9b4856537bf3a6c3a24a4e151ab275066f40b39
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thud/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/th/thud/package.nix b/pkgs/by-name/th/thud/package.nix
index ae64435a3c2c..5a4d3f68b2a5 100644
--- a/pkgs/by-name/th/thud/package.nix
+++ b/pkgs/by-name/th/thud/package.nix
@@ -2,6 +2,7 @@
 , rustPlatform
 , fetchFromGitHub
 , installShellFiles
+, nix-update-script
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -33,6 +34,8 @@ rustPlatform.buildRustPackage rec {
       --zsh <(cat target/completions/_thud)
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Generate directory thumbnails for GTK-based file browsers from images inside them";
     homepage = "https://github.com/donovanglover/thud";
