From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alterware-launcher: drop
Date: Fri, 11 Dec 2026 20:22:17 +0000
Message-ID: <601007.patch.4bf7c8f5129e@nixpkgs.nixlore.dev>
In-Reply-To: <601007@nixpkgs.nixlore.dev>
References: <601007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601007/commits/4bf7c8f5129e5cf0ed7a3d27e723613d1695dbae
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/al/alterware-launcher/package.nix | 38 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 2 files changed, 1 insertion(+), 38 deletions(-)
 delete mode 100644 pkgs/by-name/al/alterware-launcher/package.nix

diff --git a/pkgs/by-name/al/alterware-launcher/package.nix b/pkgs/by-name/al/alterware-launcher/package.nix
deleted file mode 100644
index 87c032efb814..000000000000
--- a/pkgs/by-name/al/alterware-launcher/package.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-  openssl,
-  pkg-config,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "alterware-launcher";
-  version = "0.11.6";
-
-  src = fetchFromGitHub {
-    owner = "alterware";
-    repo = "alterware-launcher";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-cJ5JRFXmy3/OKgEX/A5KOkNV3TiRXpZlgEdWJJTghhE=";
-  };
-
-  cargoHash = "sha256-O1Amsc0DwKwe1rgElQSWME9b92WsOin3urvme7EqJYg=";
-
-  buildInputs = [ openssl ];
-  nativeBuildInputs = [ pkg-config ];
-
-  env.OPENSSL_NO_VENDOR = true;
-
-  meta = {
-    description = "Official launcher for AlterWare Call of Duty mods";
-    longDescription = "Our clients are designed to restore missing features that have been removed by the developers, as well as enhance the capabilities of the games";
-    homepage = "https://alterware.dev";
-    downloadPage = "https://github.com/alterware/alterware-launcher";
-    changelog = "https://github.com/alterware/alterware-launcher/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ andrewfield ];
-    mainProgram = "alterware-launcher";
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4ffc1b3f86b0..fd1fd53ec087 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -298,6 +298,7 @@ mapAliases {
   akkoma-frontends.akkoma-fe = throw "'akkoma-frontends.akkoma-fe' has been renamed to/replaced by 'akkoma-fe'"; # Converted to throw 2025-10-27
   alac = throw "'alac' has been removed, as it was unmaintained and contains several vulnerabilities"; # Added 2026-09-26
   alexandria = throw "'alexandria' has been removed as it was unmaintained upstream and depended on webkitgtk 4.0 and libsoup 2.4 via Tauri v1"; # Added 2026-06-07
+  alterware-launcher = throw "'alterware-launcher' has been removed as it is archived upstream"; # Added 2026-12-11
   amazon-ecs-cli = throw "'amazon-ecs-cli' has been removed due to being unmaintained upstream"; # Added 2026-01-19
   amazon-qldb-shell = throw "'amazon-qldb-shell' has been removed due to being unmaintained upstream"; # Added 2025-07-30
   AMB-plugins = amb-plugins; # Added 2026-02-08
