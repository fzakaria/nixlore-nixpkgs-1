From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] snipe-it: Move to pkgs/by-name/
Date: Mon, 11 Mar 2024 17:17:10 +0000
Message-ID: <295062.patch.d95adc31ea7f@nixpkgs.nixlore.dev>
In-Reply-To: <295062@nixpkgs.nixlore.dev>
References: <295062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295062/commits/d95adc31ea7f3ae3639217f5548eda2e3fbc32fb
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5ffadd504aa886db3b911239830b0ba3dab89272)
---
 pkgs/by-name/sn/snipe-it/package.nix       | 61 ++++++++++++++++++++++
 pkgs/servers/web-apps/snipe-it/default.nix | 61 ----------------------
 pkgs/top-level/all-packages.nix            |  2 +-
 3 files changed, 62 insertions(+), 62 deletions(-)
 create mode 100644 pkgs/by-name/sn/snipe-it/package.nix
 delete mode 100644 pkgs/servers/web-apps/snipe-it/default.nix

diff --git a/pkgs/by-name/sn/snipe-it/package.nix b/pkgs/by-name/sn/snipe-it/package.nix
new file mode 100644
index 000000000000..5248df4ffad9
--- /dev/null
+++ b/pkgs/by-name/sn/snipe-it/package.nix
@@ -0,0 +1,61 @@
+{ lib
+, dataDir ? "/var/lib/snipe-it"
+, fetchFromGitHub
+, mariadb
+, nixosTests
+, php
+}:
+
+php.buildComposerProject (finalAttrs: {
+  pname = "snipe-it";
+  version = "6.3.1";
+
+  src = fetchFromGitHub {
+    owner = "snipe";
+    repo = "snipe-it";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-/IyQeSnD3lgNpxvPG11qgyL66UhvO7acZOLzk3BQI7U=";
+  };
+
+  vendorHash = "sha256-V1jiJnSe7F/4bMj/gG4cfRerfIl+eAZBARm5FgErFoE=";
+
+  postInstall = ''
+    snipe_it_out="$out/share/php/snipe-it"
+
+    # Before symlinking the following directories, copy the invalid_barcode.gif
+    # to a different location. The `snipe-it-setup` oneshot service will then
+    # copy the file back during bootstrap.
+    mkdir -p $out/share/snipe-it
+    cp $snipe_it_out/public/uploads/barcodes/invalid_barcode.gif $out/share/snipe-it/
+
+    rm -R $snipe_it_out/storage $snipe_it_out/public/uploads $snipe_it_out/bootstrap/cache
+    ln -s ${dataDir}/.env $snipe_it_out/.env
+    ln -s ${dataDir}/storage $snipe_it_out/
+    ln -s ${dataDir}/public/uploads $snipe_it_out/public/uploads
+    ln -s ${dataDir}/bootstrap/cache $snipe_it_out/bootstrap/cache
+
+    chmod +x $snipe_it_out/artisan
+
+    substituteInPlace $snipe_it_out/config/database.php --replace "env('DB_DUMP_PATH', '/usr/local/bin')" "env('DB_DUMP_PATH', '${mariadb}/bin')"
+  '';
+
+  passthru = {
+    tests = nixosTests.snipe-it;
+    phpPackage = php;
+  };
+
+  meta = with lib; {
+    description = "A free open source IT asset/license management system";
+    longDescription = ''
+      Snipe-IT was made for IT asset management, to enable IT departments to track
+      who has which laptop, when it was purchased, which software licenses and accessories
+      are available, and so on.
+      Details for snipe-it can be found on the official website at https://snipeitapp.com/.
+    '';
+    homepage = "https://snipeitapp.com/";
+    changelog = "https://github.com/snipe/snipe-it/releases/tag/v${version}";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ yayayayaka ];
+    platforms = platforms.linux;
+  };
+})
diff --git a/pkgs/servers/web-apps/snipe-it/default.nix b/pkgs/servers/web-apps/snipe-it/default.nix
deleted file mode 100644
index 5248df4ffad9..000000000000
--- a/pkgs/servers/web-apps/snipe-it/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{ lib
-, dataDir ? "/var/lib/snipe-it"
-, fetchFromGitHub
-, mariadb
-, nixosTests
-, php
-}:
-
-php.buildComposerProject (finalAttrs: {
-  pname = "snipe-it";
-  version = "6.3.1";
-
-  src = fetchFromGitHub {
-    owner = "snipe";
-    repo = "snipe-it";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-/IyQeSnD3lgNpxvPG11qgyL66UhvO7acZOLzk3BQI7U=";
-  };
-
-  vendorHash = "sha256-V1jiJnSe7F/4bMj/gG4cfRerfIl+eAZBARm5FgErFoE=";
-
-  postInstall = ''
-    snipe_it_out="$out/share/php/snipe-it"
-
-    # Before symlinking the following directories, copy the invalid_barcode.gif
-    # to a different location. The `snipe-it-setup` oneshot service will then
-    # copy the file back during bootstrap.
-    mkdir -p $out/share/snipe-it
-    cp $snipe_it_out/public/uploads/barcodes/invalid_barcode.gif $out/share/snipe-it/
-
-    rm -R $snipe_it_out/storage $snipe_it_out/public/uploads $snipe_it_out/bootstrap/cache
-    ln -s ${dataDir}/.env $snipe_it_out/.env
-    ln -s ${dataDir}/storage $snipe_it_out/
-    ln -s ${dataDir}/public/uploads $snipe_it_out/public/uploads
-    ln -s ${dataDir}/bootstrap/cache $snipe_it_out/bootstrap/cache
-
-    chmod +x $snipe_it_out/artisan
-
-    substituteInPlace $snipe_it_out/config/database.php --replace "env('DB_DUMP_PATH', '/usr/local/bin')" "env('DB_DUMP_PATH', '${mariadb}/bin')"
-  '';
-
-  passthru = {
-    tests = nixosTests.snipe-it;
-    phpPackage = php;
-  };
-
-  meta = with lib; {
-    description = "A free open source IT asset/license management system";
-    longDescription = ''
-      Snipe-IT was made for IT asset management, to enable IT departments to track
-      who has which laptop, when it was purchased, which software licenses and accessories
-      are available, and so on.
-      Details for snipe-it can be found on the official website at https://snipeitapp.com/.
-    '';
-    homepage = "https://snipeitapp.com/";
-    changelog = "https://github.com/snipe/snipe-it/releases/tag/v${version}";
-    license = licenses.agpl3Only;
-    maintainers = with maintainers; [ yayayayaka ];
-    platforms = platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c7233f47543..833ce60cd750 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27423,7 +27423,7 @@ with pkgs;
 
   smcroute = callPackage ../servers/smcroute { };
 
-  snipe-it = callPackage ../servers/web-apps/snipe-it {
+  snipe-it = callPackage ../by-name/sn/snipe-it/package.nix {
     php = php81;
   };
 
