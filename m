From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] timelens: remove
Date: Mon, 11 Nov 2024 15:33:57 +0000
Message-ID: <355224.patch.ab24e87aa87d@nixpkgs.nixlore.dev>
In-Reply-To: <355224@nixpkgs.nixlore.dev>
References: <355224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355224/commits/ab24e87aa87dabb5abbbc0ba57a80a07ae6566dc
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3 years since the last upstream commit.
---
 pkgs/by-name/ti/timelens/package.nix | 47 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 47 deletions(-)
 delete mode 100644 pkgs/by-name/ti/timelens/package.nix

diff --git a/pkgs/by-name/ti/timelens/package.nix b/pkgs/by-name/ti/timelens/package.nix
deleted file mode 100644
index 2d2f1947d6fb..000000000000
--- a/pkgs/by-name/ti/timelens/package.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-  glib,
-  gst_all_1,
-  wrapGAppsHook3,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "timelens";
-  version = "0.1.1";
-
-  src = fetchFromGitHub {
-    owner = "timelens";
-    repo = "timelens";
-    rev = version;
-    hash = "sha256-cGFM1QOuavGwGBccUEttSTp+aD+d31Cqul+AQYvbyhY=";
-  };
-
-  cargoHash = "sha256-rVE2foebSEk3zJQTAkmhoIOFyMArGnt9tLlOS7RjQYM=";
-
-  nativeBuildInputs = [
-    pkg-config
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    glib
-    gst_all_1.gstreamer
-    gst_all_1.gst-libav
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-ugly
-  ];
-
-  meta = {
-    description = "Open source project for creating visual timelines";
-    homepage = "https://timelens.blinry.org";
-    changelog = "https://github.com/timelens/timelens/blob/${src.rev}/CHANGELOG.md";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
-    mainProgram = "timelens";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index af905e1b5a9c..91130b6dc492 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1357,6 +1357,7 @@ mapAliases {
   tijolo = throw "'tijolo' has been removed due to being unmaintained"; # Added 2024-12-27
   timescale-prometheus = throw "'timescale-prometheus' has been renamed to/replaced by 'promscale'"; # Converted to throw 2024-10-17
   tightvnc = throw "'tightvnc' has been removed as the version 1.3 is not maintained upstream anymore and is insecure"; # Added 2024-08-22
+  timelens = throw "'timelens' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
   tix = tclPackages.tix; # Added 2024-10-02
   tkcvs = tkrev; # Added 2022-03-07
   tkimg = tclPackages.tkimg; # Added 2024-10-02
