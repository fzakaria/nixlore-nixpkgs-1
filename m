From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] titanium: remove
Date: Mon, 09 Dec 2024 22:49:44 +0000
Message-ID: <363755.patch.7de778c64d85@nixpkgs.nixlore.dev>
In-Reply-To: <363755@nixpkgs.nixlore.dev>
References: <363755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363755/commits/7de778c64d85d5c915871d090d160d68ac8db50a
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/titanium/package.nix       | 29 ----------------------
 pkgs/development/node-packages/aliases.nix |  1 -
 2 files changed, 30 deletions(-)
 delete mode 100644 pkgs/by-name/ti/titanium/package.nix

diff --git a/pkgs/by-name/ti/titanium/package.nix b/pkgs/by-name/ti/titanium/package.nix
deleted file mode 100644
index 28a92af107d1..000000000000
--- a/pkgs/by-name/ti/titanium/package.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib
-, buildNpmPackage
-, fetchFromGitHub
-}:
-
-buildNpmPackage rec {
-  pname = "titanium";
-  version = "6.1.1";
-
-  src = fetchFromGitHub {
-    owner = "tidev";
-    repo = "titanium-cli";
-    rev = "v${version}";
-    hash = "sha256-eJHf4vbapCaIVk0Xc0sml14jkFCsS/Gv7ftaFakB5rI=";
-  };
-
-  npmDepsHash = "sha256-60r+zqUCSDvQgrjg5SGfZiv87AoGx1XcnbW1ki1sbCM=";
-
-  dontNpmBuild = true;
-
-  meta = {
-    changelog = "https://github.com/tidev/titanium-cli/blob/${src.rev}/CHANGELOG.md";
-    description = "Command Line Tool for creating and building Titanium Mobile applications and modules";
-    homepage = "https://github.com/tidev/titanium-cli";
-    license = lib.licenses.asl20;
-    mainProgram = "titanium";
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
index 270385e8c405..d187b9ee4378 100644
--- a/pkgs/development/node-packages/aliases.nix
+++ b/pkgs/development/node-packages/aliases.nix
@@ -201,7 +201,6 @@ mapAliases {
   inherit (pkgs) textlint-rule-write-good; # Added 2024-05-16
   thelounge = pkgs.thelounge; # Added 2023-05-22
   three = throw "three was removed because it was no longer needed"; # Added 2023-09-08
-  inherit (pkgs) titanium; # added 2023-08-17
   triton = pkgs.triton; # Added 2023-05-06
   typescript = pkgs.typescript; # Added 2023-06-21
   inherit (pkgs) typescript-language-server; # added 2024-02-27
