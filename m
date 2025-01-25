From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] termplay: remove
Date: Sat, 25 Jan 2025 11:51:20 +0000
Message-ID: <376671.patch.127a5a84f24f@nixpkgs.nixlore.dev>
In-Reply-To: <376671@nixpkgs.nixlore.dev>
References: <376671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376671/commits/127a5a84f24f596c3bb2e0751a4017ecc7f558c6
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Author passed away in 2021.

Link: https://www.redox-os.org/news/open-source-mental-health/
---
 pkgs/by-name/te/termplay/package.nix | 47 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 47 deletions(-)
 delete mode 100644 pkgs/by-name/te/termplay/package.nix

diff --git a/pkgs/by-name/te/termplay/package.nix b/pkgs/by-name/te/termplay/package.nix
deleted file mode 100644
index 79fcd6f03687..000000000000
--- a/pkgs/by-name/te/termplay/package.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  rustPlatform,
-  fetchFromGitLab,
-  lib,
-  makeWrapper,
-  gst_all_1,
-  libsixel,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "termplay";
-  version = "2.0.6";
-
-  src = fetchFromGitLab {
-    owner = "jD91mZM2";
-    repo = "termplay";
-    rev = "v${version}";
-    sha256 = "1w7hdqgqr1jgxid3k7f2j52wz31gv8bzr9rsm6xzp7nnihp6i45p";
-  };
-
-  cargoHash = "sha256-i7toHEewkpQ85aj4PK4SLJQCfUllUqkqIWLaOEk3NyI=";
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-ugly
-    gst_all_1.gst-plugins-bad
-    libsixel
-  ];
-
-  buildFeatures = [ "bin" ];
-
-  postInstall = ''
-    wrapProgram $out/bin/termplay --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"
-  '';
-
-  meta = with lib; {
-    description = "Play an image/video in your terminal";
-    homepage = "https://jd91mzm2.github.io/termplay/";
-    license = licenses.mit;
-    maintainers = [ ];
-    platforms = platforms.unix;
-    mainProgram = "termplay";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index af905e1b5a9c..c142a9c58534 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1351,6 +1351,7 @@ mapAliases {
   temurin-jre-bin-22 = throw "Temurin 22 has been removed as it has reached its end of life"; # Added 2024-09-24
   temurin-bin-22 = throw "Temurin 22 has been removed as it has reached its end of life"; # Added 2024-09-24
   tepl = libgedit-tepl; # Added 2024-04-29
+  termplay = throw "'termplay' has been removed due to lack of maintenance upstream"; # Added 2025-01-25
   testVersion = testers.testVersion; # Added 2022-04-20
   tfplugindocs = terraform-plugin-docs; # Added 2023-11-01
   invalidateFetcherByDrvHash = testers.invalidateFetcherByDrvHash; # Added 2022-05-05
