From: "normalc" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ruffle: add postInstall phase for desktop files on Linux
Date: Sun, 05 Jan 2025 00:31:50 +0000
Message-ID: <371012.patch.e540e5de9ebf@nixpkgs.nixlore.dev>
In-Reply-To: <371012@nixpkgs.nixlore.dev>
References: <371012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371012/commits/e540e5de9ebfbd3f58393db51b796946f60fc22c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/ruffle/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
index 511a7b63fa89..a05fbf8cbb02 100644
--- a/pkgs/by-name/ru/ruffle/package.nix
+++ b/pkgs/by-name/ru/ruffle/package.nix
@@ -66,6 +66,16 @@ rustPlatform.buildRustPackage {
 
   dontWrapGApps = true;
 
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    install -Dm644 -t $out/share/icons/hicolor/scalable/apps/ desktop/packages/linux/rs.ruffle.Ruffle.svg
+
+    install -Dm644 -t $out/share/applications/ desktop/packages/linux/rs.ruffle.Ruffle.desktop
+    substituteInPlace $out/share/applications/rs.ruffle.Ruffle.desktop \
+    --replace-fail "Exec=ruffle %u" "Exec=ruffle_desktop %u"
+
+    install -Dm644 -t $out/share/metainfo/ desktop/packages/linux/rs.ruffle.Ruffle.metainfo.xml
+  '';
+
   preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     patchelf $out/bin/ruffle_desktop \
       --add-needed libxkbcommon-x11.so \
