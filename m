From: "Zitrone" <nix@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/40] archi: lowercase pname and finalAttrs
Date: Wed, 12 Jun 2024 04:43:12 +0000
Message-ID: <319219.patch.7729a4841f7f@nixpkgs.nixlore.dev>
In-Reply-To: <319219@nixpkgs.nixlore.dev>
References: <319219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319219/commits/7729a4841f7fb15086e702e1b0ec426df42846ee
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/archi/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/archi/default.nix b/pkgs/tools/misc/archi/default.nix
index e933edf3642b..01467df38c17 100644
--- a/pkgs/tools/misc/archi/default.nix
+++ b/pkgs/tools/misc/archi/default.nix
@@ -10,21 +10,21 @@
 , nixosTests
 }:
 
-stdenv.mkDerivation rec {
-  pname = "Archi";
+stdenv.mkDerivation (finalAttrs: {
+  pname = "archi";
   version = "5.3.0";
 
   src = {
     "x86_64-linux" = fetchurl {
-      url = "https://www.archimatetool.com/downloads/archi/${version}/Archi-Linux64-${version}.tgz";
+      url = "https://www.archimatetool.com/downloads/archi/${finalAttrs.version}/Archi-Linux64-${finalAttrs.version}.tgz";
       hash = "sha256-ngO3YFCChsnefxdxtR00Dy736K2GYnTEYI4vKWLnPsw=";
     };
     "x86_64-darwin" = fetchurl {
-      url = "https://www.archimatetool.com/downloads/archi/${version}/Archi-Mac-${version}.dmg";
+      url = "https://www.archimatetool.com/downloads/archi/${finalAttrs.version}/Archi-Mac-${finalAttrs.version}.dmg";
       hash = "sha256-dL1c7IrbDMY/WbijQh1dCmCrRQQhj4fjGN+6m19OjO0=";
     };
     "aarch64-darwin" = fetchurl {
-      url = "https://www.archimatetool.com/downloads/archi/${version}/Archi-Mac-Silicon-${version}.dmg";
+      url = "https://www.archimatetool.com/downloads/archi/${finalAttrs.version}/Archi-Mac-Silicon-${finalAttrs.version}.dmg";
       hash = "sha256-iczIUm1LCAjYKOyHXbFCgb+zoUxxATSOVkB8Ldk7pxQ=";
     };
   }.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
@@ -81,4 +81,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ earldouglas paumr ];
     mainProgram = "Archi";
   };
-}
+})
