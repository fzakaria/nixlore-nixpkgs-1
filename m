From: "Cryolitia PukNgae" <Cryolitia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maa-cli: disable build feature `core_installer`
Date: Tue, 06 Aug 2024 08:26:45 +0000
Message-ID: <332659.patch.ce39f8f5749a@nixpkgs.nixlore.dev>
In-Reply-To: <332659@nixpkgs.nixlore.dev>
References: <332659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332659/commits/ce39f8f5749a66e5e0da18a17970e11d6e5cd2cb
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To prevent user from downloading MaaCore prebuild binary
---
 pkgs/by-name/ma/maa-cli/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/maa-cli/package.nix b/pkgs/by-name/ma/maa-cli/package.nix
index fcbb89c8e339..969f31d87dee 100644
--- a/pkgs/by-name/ma/maa-cli/package.nix
+++ b/pkgs/by-name/ma/maa-cli/package.nix
@@ -42,10 +42,7 @@ rustPlatform.buildRustPackage rec {
 
   # https://github.com/MaaAssistantArknights/maa-cli/pull/126
   buildNoDefaultFeatures = true;
-  buildFeatures = [
-    "git2"
-    "core_installer"
-  ];
+  buildFeatures = [ "git2" ];
 
   cargoHash = "sha256-C4NkJc7msyaUjQAsc0kbDwkr0cj3Esv+JjA24RvFsXA=";
 
