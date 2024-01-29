From: "Gaurang Ingale" <gaurang.ingale@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Move the chmod command to the buildPhase
Date: Mon, 29 Jan 2024 21:35:03 +0000
Message-ID: <284843.patch.d21b260d9520@nixpkgs.nixlore.dev>
In-Reply-To: <284843@nixpkgs.nixlore.dev>
References: <284843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284843/commits/d21b260d9520a901453145c10b074e97f0c51066
X-GitHub-Login: gaurang-ingale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/microsoft-edge/browser.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/microsoft-edge/browser.nix b/pkgs/applications/networking/browsers/microsoft-edge/browser.nix
index 8646e31fb5bd..a23d6ab2d8cb 100644
--- a/pkgs/applications/networking/browsers/microsoft-edge/browser.nix
+++ b/pkgs/applications/networking/browsers/microsoft-edge/browser.nix
@@ -99,6 +99,8 @@ stdenv.mkDerivation rec {
       ];
     };
   in ''
+    chmod 4755 opt/microsoft/msedge/msedge-sandbox
+
     patchelf \
       --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
       --set-rpath "${libPath.msedge}" \
@@ -143,8 +145,6 @@ stdenv.mkDerivation rec {
     rm -rf $out/share/doc
     rm -rf $out/opt/microsoft/${shortName}/cron
 
-    chmod 4755 $out/opt/microsoft/msedge/msedge-sandbox
-
     for icon in '16' '24' '32' '48' '64' '128' '256'
     do
       ${ "icon_source=$out/opt/microsoft/${shortName}/product_logo_\${icon}${iconSuffix}.png" }
