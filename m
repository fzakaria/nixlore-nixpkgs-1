From: "DCsunset" <DCsunset@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/stirling-pdf: fix external dependencies and service permissions
Date: Thu, 16 Jan 2025 04:58:44 +0000
Message-ID: <374225.patch.8acf8946722c@nixpkgs.nixlore.dev>
In-Reply-To: <374225@nixpkgs.nixlore.dev>
References: <374225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374225/commits/8acf8946722cac8e14a3074782e626015b5fbfe6
X-GitHub-Login: DCsunset
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/stirling-pdf.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/stirling-pdf.nix b/nixos/modules/services/web-apps/stirling-pdf.nix
index 48fe744b6014..03946c6254dc 100644
--- a/nixos/modules/services/web-apps/stirling-pdf.nix
+++ b/nixos/modules/services/web-apps/stirling-pdf.nix
@@ -46,19 +46,27 @@ in
     systemd.services.stirling-pdf = {
       environment = lib.mapAttrs (_: toString) cfg.environment;
 
-      # following https://github.com/Stirling-Tools/Stirling-PDF#locally
+      # following https://docs.stirlingpdf.com/Installation/Unix%20Installation
       path =
         with pkgs;
         [
+          # `which` is used to test command availability
+          # See https://github.com/Stirling-Tools/Stirling-PDF/blob/main/src/main/java/stirling/software/SPDF/config/ExternalAppDepConfig.java#L42
+          which
           unpaper
           libreoffice
+          qpdf
           ocrmypdf
           poppler_utils
           unoconv
-          opencv
           pngquant
           tesseract
-          python3Packages.weasyprint
+          (python3.withPackages (
+            p: with p; [
+              weasyprint
+              opencv-python-headless
+            ]
+          ))
           ghostscript_headless
         ]
         ++ lib.optional (cfg.environment.INSTALL_BOOK_AND_ADVANCED_HTML_OPS or "false" == "true") calibre;
@@ -102,7 +110,7 @@ in
         RestrictRealtime = true;
         SystemCallArchitectures = "native";
         SystemCallFilter = [
-          "~@cpu-emulation @debug @keyring @mount @obsolete @privileged @resources @clock @setuid @chown"
+          "~@cpu-emulation @debug @keyring @mount @obsolete @privileged @clock @setuid @chown"
         ];
         UMask = "0077";
       };
