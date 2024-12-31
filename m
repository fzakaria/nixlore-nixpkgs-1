From: "Victor B." <contact@itsvic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cider-2: 2.5.0 -> 2.6.0
Date: Tue, 31 Dec 2024 16:57:04 +0000
Message-ID: <369720.patch.d6d119035088@nixpkgs.nixlore.dev>
In-Reply-To: <369720@nixpkgs.nixlore.dev>
References: <369720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369720/commits/d6d119035088ba2d0b9f29560225feda95caf250
X-GitHub-Login: itsvic-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cider-2/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ci/cider-2/package.nix b/pkgs/by-name/ci/cider-2/package.nix
index 6db18df4cbed..72be06630aa1 100644
--- a/pkgs/by-name/ci/cider-2/package.nix
+++ b/pkgs/by-name/ci/cider-2/package.nix
@@ -7,12 +7,12 @@
 
 appimageTools.wrapType2 rec {
   pname = "cider-2";
-  version = "2.5.0";
+  version = "2.6.0";
 
   src = requireFile {
-    name = "Cider-linux-appimage-x64.AppImage";
+    name = "cider-linux-x64.AppImage";
     url = "https://cidercollective.itch.io/cider";
-    sha256 = "1nm35psq9ddii2c15kb03ifcn43fimvc4yzb4cpm1gqsiz4w21qz";
+    sha256 = "18by764idifnjs5h2cydv4qjm7w95lzdlxjkscp289w3jdpbmd05";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -22,7 +22,7 @@ appimageTools.wrapType2 rec {
       contents = appimageTools.extract {
         inherit version src;
         # HACK: this looks for a ${pname}.desktop, where `cider-2.desktop` doesn't exist
-        pname = "cider";
+        pname = "Cider";
       };
     in
     ''
@@ -30,9 +30,9 @@ appimageTools.wrapType2 rec {
          --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
          --add-flags "--no-sandbox --disable-gpu-sandbox" # Cider 2 does not start up properly without these from my preliminary testing
 
-      install -m 444 -D ${contents}/cider.desktop $out/share/applications/${pname}.desktop
+      install -m 444 -D ${contents}/Cider.desktop $out/share/applications/${pname}.desktop
       substituteInPlace $out/share/applications/${pname}.desktop \
-        --replace-warn 'Exec=AppRun --no-sandbox' 'Exec=${pname}'
+        --replace-warn 'Exec=Cider' 'Exec=${pname}'
       cp -r ${contents}/usr/share/icons $out/share
     '';
 
