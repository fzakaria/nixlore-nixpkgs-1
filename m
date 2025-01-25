From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] void: remove
Date: Sat, 25 Jan 2025 12:04:35 +0000
Message-ID: <376676.patch.0a4fddb33955@nixpkgs.nixlore.dev>
In-Reply-To: <376676@nixpkgs.nixlore.dev>
References: <376676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376676/commits/0a4fddb33955ba05d755b09032d71bbb7857380f
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2 years since the last upstream commit.
---
 pkgs/by-name/vo/void/package.nix | 30 ------------------------------
 pkgs/top-level/aliases.nix       |  1 +
 2 files changed, 1 insertion(+), 30 deletions(-)
 delete mode 100644 pkgs/by-name/vo/void/package.nix

diff --git a/pkgs/by-name/vo/void/package.nix b/pkgs/by-name/vo/void/package.nix
deleted file mode 100644
index 9f45138b2d29..000000000000
--- a/pkgs/by-name/vo/void/package.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "void";
-  version = "1.1.5";
-
-  src = fetchFromGitHub {
-    owner = "spacejam";
-    repo = "void";
-    rev = version;
-    sha256 = "08vazw4rszqscjz988k89z28skyj3grm81bm5iwknxxagmrb20fz";
-  };
-
-  # The tests are long-running and not that useful
-  doCheck = false;
-
-  cargoHash = "sha256-4LLm8EIGR9YJyVlSLRsQmBJc0QZaxBQafE4VLsDyAfI=";
-
-  meta = with lib; {
-    description = "Terminal-based personal organizer";
-    homepage = "https://github.com/spacejam/void";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ spacekookie ];
-    mainProgram = "void";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index af905e1b5a9c..7236e373d190 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1443,6 +1443,7 @@ mapAliases {
   virtscreen = throw "'virtscreen' has been removed, as it was broken and unmaintained"; # Added 2024-10-17
   vkBasalt = vkbasalt; # Added 2022-11-22
   vkdt-wayland = vkdt; # Added 2024-04-19
+  void = throw "'void' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
   volnoti = throw "'volnoti' has been removed due to lack of maintenance upstream."; # Added 2024-12-04
   vuze = throw "'vuze' was removed because it is unmaintained upstream and insecure (CVE-2018-13417). BiglyBT is a maintained fork."; # Added 2024-11-22
   inherit (libsForQt5.mauiPackages) vvave; # added 2022-05-17
