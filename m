From: "lyranico" <lyranico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mihomo-party: use patchelf
Date: Fri, 31 Jan 2025 19:30:51 +0000
Message-ID: <378344.patch.2da5248f8402@nixpkgs.nixlore.dev>
In-Reply-To: <378344@nixpkgs.nixlore.dev>
References: <378344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378344/commits/2da5248f84020065c1ade1cf3d2342e292fcbcaa
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mihomo-party/package.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/mi/mihomo-party/package.nix b/pkgs/by-name/mi/mihomo-party/package.nix
index c510a4dd2f8b..b4e8203ed352 100644
--- a/pkgs/by-name/mi/mihomo-party/package.nix
+++ b/pkgs/by-name/mi/mihomo-party/package.nix
@@ -54,30 +54,27 @@ stdenv.mkDerivation {
     (lib.getLib stdenv.cc.cc)
   ];
 
-  runtimeDependencies = map lib.getLib [
-    udev
-    libayatana-appindicator
-  ];
-
   installPhase = ''
     runHook preInstall
 
-    mkdir $out
+    mkdir -p $out/bin
     cp -r opt/mihomo-party usr/share $out
     substituteInPlace $out/share/applications/mihomo-party.desktop \
       --replace-fail "/opt/mihomo-party/mihomo-party" "mihomo-party"
+    ln -s $out/mihomo-party/mihomo-party $out/bin/mihomo-party
 
     runHook postInstall
   '';
 
   preFixup = ''
-    mkdir $out/bin
-    makeWrapper $out/mihomo-party/mihomo-party $out/bin/mihomo-party \
-      --prefix LD_LIBRARY_PATH : "${
+    patchelf --add-needed libGL.so.1 \
+      --add-rpath ${
         lib.makeLibraryPath [
           libGL
+          udev
+          libayatana-appindicator
         ]
-      }"
+      } $out/mihomo-party/mihomo-party
   '';
 
   meta = {
