From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clash-verge-rev: add missing patch for kde
Date: Sat, 28 Dec 2024 08:28:20 +0000
Message-ID: <368754.patch.061e93f35743@nixpkgs.nixlore.dev>
In-Reply-To: <368754@nixpkgs.nixlore.dev>
References: <368754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368754/commits/061e93f3574377ccc7ad0d6289486c6bd9ff9264
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clash-verge-rev/package.nix   | 4 ++++
 pkgs/by-name/cl/clash-verge-rev/unwrapped.nix | 8 +++++++-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
index 1990b67ac865..c90218f2f36c 100644
--- a/pkgs/by-name/cl/clash-verge-rev/package.nix
+++ b/pkgs/by-name/cl/clash-verge-rev/package.nix
@@ -70,6 +70,10 @@ let
   meta = {
     description = "Clash GUI based on tauri";
     homepage = "https://github.com/clash-verge-rev/clash-verge-rev";
+    longDescription = ''
+      Clash GUI based on tauri
+      Setting NixOS option `programs.clash-verge.enable = true` is recommended.
+    '';
     license = lib.licenses.gpl3Only;
     mainProgram = "clash-verge";
     maintainers = with lib.maintainers; [
diff --git a/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix b/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
index 644a5f2871a9..181ddafafd5c 100644
--- a/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
+++ b/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
@@ -10,6 +10,8 @@
   libsoup,
   rustPlatform,
   makeDesktopItem,
+  libsForQt5,
+  kdePackages,
   meta,
   webkitgtk_4_1,
   openssl,
@@ -32,7 +34,11 @@ rustPlatform.buildRustPackage {
         --replace-fail "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
 
       substituteInPlace $cargoDepsCopy/sysproxy-*/src/linux.rs \
-        --replace-fail '"gsettings"' '"${glib.bin}/bin/gsettings"'
+        --replace-fail '"gsettings"' '"${glib.bin}/bin/gsettings"' \
+        --replace-fail '"kreadconfig5"' '"${libsForQt5.kconfig}/bin/kreadconfig5"' \
+        --replace-fail '"kreadconfig6"' '"${kdePackages.kconfig}/bin/kreadconfig6"' \
+        --replace-fail '"kwriteconfig5"' '"${libsForQt5.kconfig}/bin/kwriteconfig5"' \
+        --replace-fail '"kwriteconfig6"' '"${kdePackages.kconfig}/bin/kwriteconfig6"'
 
       substituteInPlace ./tauri.conf.json \
         --replace-fail '"frontendDist": "../dist",' '"frontendDist": "${webui}",' \
