From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ticketbooth: drop
Date: Fri, 11 Dec 2026 19:35:01 +0000
Message-ID: <600974.patch.2c885968e647@nixpkgs.nixlore.dev>
In-Reply-To: <600974@nixpkgs.nixlore.dev>
References: <600974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600974/commits/2c885968e64742aee81da4528364781a396625c2
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/ticketbooth/package.nix | 69 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 2 files changed, 1 insertion(+), 69 deletions(-)
 delete mode 100644 pkgs/by-name/ti/ticketbooth/package.nix

diff --git a/pkgs/by-name/ti/ticketbooth/package.nix b/pkgs/by-name/ti/ticketbooth/package.nix
deleted file mode 100644
index fecbe0ac4fd4..000000000000
--- a/pkgs/by-name/ti/ticketbooth/package.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  appstream,
-  blueprint-compiler,
-  desktop-file-utils,
-  fetchFromGitHub,
-  gettext,
-  glib,
-  gtk4,
-  lib,
-  libadwaita,
-  meson,
-  ninja,
-  nix-update-script,
-  pkg-config,
-  python3Packages,
-  wrapGAppsHook4,
-}:
-
-python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "ticketbooth";
-  version = "1.2.0";
-  pyproject = false;
-
-  src = fetchFromGitHub {
-    owner = "aleiepure";
-    repo = "ticketbooth";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-eP5wYNusBcQLMu4MljfcO9QLY74v5Sb8gITx5dDVLpM=";
-  };
-
-  nativeBuildInputs = [
-    appstream # for appstreamcli
-    blueprint-compiler
-    desktop-file-utils # for desktop-file-validate
-    gettext # for msgfmt
-    glib # for glib-compile-schemas
-    gtk4 # for gtk4-update-icon-cache
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook4
-  ];
-
-  mesonFlags = [
-    (lib.mesonBool "prerelease" false)
-  ];
-
-  buildInputs = [
-    libadwaita
-  ];
-
-  dependencies = with python3Packages; [
-    pillow
-    pygobject3
-    tmdbsimple
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    changelog = "https://github.com/aleiepure/ticketbooth/releases/tag/${finalAttrs.src.tag}";
-    description = "Keep track of your favorite shows";
-    homepage = "https://github.com/aleiepure/ticketbooth";
-    license = lib.licenses.gpl3Plus;
-    mainProgram = "ticketbooth";
-    maintainers = [ lib.maintainers.dotlambda ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4ffc1b3f86b0..4fad05f75112 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2844,6 +2844,7 @@ mapAliases {
   thunderbird-140 = throw "Thunderbird 140 has been removed. Use thunderbird-esr instead."; # Added 2026-10-08
   thunderbird-140-unwrapped = throw "Thunderbird 140 has been removed. Use thunderbird-esr-unwrapped instead."; # Added 2026-10-08
   tibia = throw "'tibia' has been removed from nixpkgs due to being broken and unmaintained"; # Added 2026-05-16
+  ticketbooth = throw "'ticketbooth' has been removed as it is archived upstream"; # Added 2026-12-11
   ticpp = throw "'ticpp' has been removed due to being unmaintained"; # Added 2025-09-10
   tidb = throw "TiDB has been removed because of hard dependency on TiKV which is challenging to package"; # Added 2026-05-03
   timemachine = throw "'timemachine' has been removed as it depended on the deprecated GTK 2 engine"; # Added 2026-08-13
