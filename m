From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uq: remove
Date: Sat, 25 Jan 2025 12:01:42 +0000
Message-ID: <376674.patch.45c03ae758d9@nixpkgs.nixlore.dev>
In-Reply-To: <376674@nixpkgs.nixlore.dev>
References: <376674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376674/commits/45c03ae758d94c808ca4274b4a8c660c774d186d
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7 years since the last upstream commit.  Lockfile is too old for
fetchCargoVendor.
---
 pkgs/by-name/uq/uq/package.nix | 30 ------------------------------
 pkgs/top-level/aliases.nix     |  1 +
 2 files changed, 1 insertion(+), 30 deletions(-)
 delete mode 100644 pkgs/by-name/uq/uq/package.nix

diff --git a/pkgs/by-name/uq/uq/package.nix b/pkgs/by-name/uq/uq/package.nix
deleted file mode 100644
index 794105920955..000000000000
--- a/pkgs/by-name/uq/uq/package.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "uq";
-  version = "unstable-2018-05-27";
-
-  src = fetchFromGitHub {
-    owner = "lostutils";
-    repo = "uq";
-    rev = "118bc2f3b1cf292afdffbc1cb4415d150b323165";
-    sha256 = "1qqqmdk0v1d3ckasmmw5lbrkvhkv0nws4bzi9cfi1ndhrbvbkbxb";
-  };
-
-  cargoHash = "sha256-hBV+mqN4rnHGKAVRtlk2VFml/T9YQxzGTvGK2jcCwNw=";
-
-  meta = with lib; {
-    description = "Simple, user-friendly alternative to sort | uniq";
-    homepage = "https://github.com/lostutils/uq";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      doronbehar
-      matthiasbeyer
-    ];
-    mainProgram = "uq";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index af905e1b5a9c..a43777719ae5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1406,6 +1406,7 @@ mapAliases {
   unifiStable = throw "'unifiStable' has been removed since UniFi no longer has LTS and stable releases. Use `pkgs.unifi` instead."; # Converted to throw 2024-04-11
   unl0kr = throw "'unl0kr' is now included with buffybox. Use `pkgs.buffybox` instead."; # Removed 2024-12-20
   untrunc = throw "'untrunc' has been renamed to/replaced by 'untrunc-anthwlock'"; # Converted to throw 2024-10-17
+  uq = throw "'uq' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
   urxvt_autocomplete_all_the_things = throw "'urxvt_autocomplete_all_the_things' has been renamed to/replaced by 'rxvt-unicode-plugins.autocomplete-all-the-things'"; # Converted to throw 2024-10-17
   urxvt_bidi = throw "'urxvt_bidi' has been renamed to/replaced by 'rxvt-unicode-plugins.bidi'"; # Converted to throw 2024-10-17
   urxvt_font_size = throw "'urxvt_font_size' has been renamed to/replaced by 'rxvt-unicode-plugins.font-size'"; # Converted to throw 2024-10-17
