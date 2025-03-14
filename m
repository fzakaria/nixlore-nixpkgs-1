From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_7/8]_akkoma-emoji.blobs=5Fgg:_move_to_top=E2=80=90level_?= =?utf-8?q?&_migrate_to_pkgs/by-name?=
Date: Fri, 14 Mar 2025 14:35:19 +0000
Message-ID: <389844.patch.6a55cc63f3ab@nixpkgs.nixlore.dev>
In-Reply-To: <389844@nixpkgs.nixlore.dev>
References: <389844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389844/commits/6a55cc63f3abdf4c1e3cebf0842607dcc9a7f177
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/akkoma.nix |  2 +-
 pkgs/by-name/bl/blobs_gg/package.nix       | 39 ++++++++++++++++++++++
 pkgs/servers/akkoma/emoji/blobs_gg.nix     | 39 ----------------------
 pkgs/top-level/all-packages.nix            |  4 ---
 4 files changed, 40 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/by-name/bl/blobs_gg/package.nix
 delete mode 100644 pkgs/servers/akkoma/emoji/blobs_gg.nix

diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
index 1529d63dde57..9df89c65a3cf 100644
--- a/nixos/modules/services/web-apps/akkoma.nix
+++ b/nixos/modules/services/web-apps/akkoma.nix
@@ -557,7 +557,7 @@ in {
         default = null;
         example = literalExpression ''
           {
-            "emoji/blobs.gg" = pkgs.akkoma-emoji.blobs_gg;
+            "emoji/blobs.gg" = pkgs.blobs_gg;
             "static/terms-of-service.html" = pkgs.writeText "terms-of-service.html" '''
               …
             ''';
diff --git a/pkgs/by-name/bl/blobs_gg/package.nix b/pkgs/by-name/bl/blobs_gg/package.nix
new file mode 100644
index 000000000000..19e429ebf54f
--- /dev/null
+++ b/pkgs/by-name/bl/blobs_gg/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+}:
+
+let
+  rev = "e764ba00b9c34524e3ff3ffd19a44fa2a5c296a5";
+in
+stdenvNoCC.mkDerivation {
+  pname = "blobs.gg";
+  version = "unstable-2019-07-24";
+
+  src = fetchurl {
+    url = "https://git.pleroma.social/pleroma/emoji-index/-/raw/${rev}/packs/blobs_gg.zip";
+    hash = "sha256-OhLzoYFnjVs1hKYglUEbDWCjNRGBNZENh5kg+K3lpX8=";
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [ unzip ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp *.png LICENSE $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Blob emoji from blobs.gg repacked as APNG";
+    homepage = "https://blobs.gg";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mvs ];
+  };
+}
diff --git a/pkgs/servers/akkoma/emoji/blobs_gg.nix b/pkgs/servers/akkoma/emoji/blobs_gg.nix
deleted file mode 100644
index 19e429ebf54f..000000000000
--- a/pkgs/servers/akkoma/emoji/blobs_gg.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchurl,
-  unzip,
-}:
-
-let
-  rev = "e764ba00b9c34524e3ff3ffd19a44fa2a5c296a5";
-in
-stdenvNoCC.mkDerivation {
-  pname = "blobs.gg";
-  version = "unstable-2019-07-24";
-
-  src = fetchurl {
-    url = "https://git.pleroma.social/pleroma/emoji-index/-/raw/${rev}/packs/blobs_gg.zip";
-    hash = "sha256-OhLzoYFnjVs1hKYglUEbDWCjNRGBNZENh5kg+K3lpX8=";
-  };
-
-  sourceRoot = ".";
-
-  nativeBuildInputs = [ unzip ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out
-    cp *.png LICENSE $out
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Blob emoji from blobs.gg repacked as APNG";
-    homepage = "https://blobs.gg";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ mvs ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1b2e2f135c14..2d697bdfc630 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -935,10 +935,6 @@ with pkgs;
     python3 = python311;
   };
 
-  akkoma-emoji = recurseIntoAttrs {
-    blobs_gg = callPackage ../servers/akkoma/emoji/blobs_gg.nix { };
-  };
-
   aegisub = callPackage ../by-name/ae/aegisub/package.nix ({
     luajit = luajit.override { enable52Compat = true; };
   } // (config.aegisub or {}));
