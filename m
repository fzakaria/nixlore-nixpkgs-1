From: "Guillaume Matheron" <guillaume+github@matheron.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nosql-booster: init at 8.1.9
Date: Sat, 09 Nov 2024 16:03:29 +0000
Message-ID: <354798.patch.6d18d5c27d45@nixpkgs.nixlore.dev>
In-Reply-To: <354798@nixpkgs.nixlore.dev>
References: <354798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354798/commits/6d18d5c27d454a0e604b2d1d76d2a3e9cf014cf1
X-GitHub-Login: guillaumematheron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GUI tool for MongoDB Server
---
 pkgs/by-name/no/nosql-booster/package.nix | 41 +++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/no/nosql-booster/package.nix

diff --git a/pkgs/by-name/no/nosql-booster/package.nix b/pkgs/by-name/no/nosql-booster/package.nix
new file mode 100644
index 000000000000..7f0a145a5e9f
--- /dev/null
+++ b/pkgs/by-name/no/nosql-booster/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  platforms,
+  appimageTools,
+  fetchurl,
+}:
+let
+  pname = "nosql-booster";
+  version = "8.1.9";
+  src = fetchurl {
+    url = "https://s3.nosqlbooster.com/download/releasesv8/nosqlbooster4mongo-${version}.AppImage";
+    sha256 = "sha256-ZJdCHOodJel7Apb//s96vrf1Ruml/NLUMQ9eFFR9tfU=";
+  };
+  meta = {
+    homepage = "https://nosqlbooster.com/";
+    description = "GUI tool for MongoDB Server";
+    changelog = "https://nosqlbooster.com/blog/announcing-nosqlbooster-81/#version-819";
+    maintainers = with lib.maintainers; [ guillaumematheron ];
+    license = lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "nosql-booster";
+  };
+
+  appimageContents = appimageTools.extract { inherit pname version src; };
+in
+appimageTools.wrapType2 {
+  inherit
+    pname
+    version
+    src
+    meta
+    ;
+
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/nosqlbooster4mongo.desktop $out/share/applications/nosqlbooster4mongo.desktop
+    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/nosqlbooster4mongo.png \
+      $out/share/icons/hicolor/512x512/apps/nosqlbooster4mongo.png
+    substituteInPlace $out/share/applications/nosqlbooster4mongo.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=${meta.mainProgram}'
+  '';
+}
