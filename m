From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mihomo-party: 1.5.12 -> 1.6.0
Date: Sat, 11 Jan 2025 17:15:29 +0000
Message-ID: <372986.patch.820bf60bfaf9@nixpkgs.nixlore.dev>
In-Reply-To: <372986@nixpkgs.nixlore.dev>
References: <372986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372986/commits/820bf60bfaf929e72a6597018b2c66c6cc52d517
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mihomo-party/package.nix | 49 ++++++++++--------------
 pkgs/by-name/mi/mihomo-party/update.sh   |  2 +-
 2 files changed, 22 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/mi/mihomo-party/package.nix b/pkgs/by-name/mi/mihomo-party/package.nix
index 8c46298a4005..e475cd4d122b 100644
--- a/pkgs/by-name/mi/mihomo-party/package.nix
+++ b/pkgs/by-name/mi/mihomo-party/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchurl,
   dpkg,
-  wrapGAppsHook3,
   autoPatchelfHook,
   nss,
   nspr,
@@ -13,37 +12,32 @@
   udev,
   libayatana-appindicator,
   libGL,
+  makeWrapper,
 }:
-let
-  version = "1.5.12";
+
+stdenv.mkDerivation rec {
+  pname = "mihomo-party";
+  version = "1.6.0";
+
   src =
     let
-      inherit (stdenv.hostPlatform) system;
-      selectSystem = attrs: attrs.${system};
-      suffix = selectSystem {
+      selectSystem = attrs: attrs.${stdenv.hostPlatform.system};
+      arch = selectSystem {
         x86_64-linux = "amd64";
         aarch64-linux = "arm64";
       };
-      hash = selectSystem {
-        x86_64-linux = "sha256-1vJ2FcJOcpNyfSm5HyLkexsULBBPlI0AW2jXuhK8khA=";
-        aarch64-linux = "sha256-P+zCO6HxcQJAGIVxOSRga+1Bqtn31mw2v+/EyEDpgF8=";
-      };
     in
     fetchurl {
-      url = "https://github.com/mihomo-party-org/mihomo-party/releases/download/v${version}/mihomo-party-linux-${version}-${suffix}.deb";
-      inherit hash;
+      url = "https://github.com/mihomo-party-org/mihomo-party/releases/download/v${version}/mihomo-party-linux-${version}-${arch}.deb";
+      hash = selectSystem {
+        x86_64-linux = "sha256-dcjw4qGs6Q04LzY2cQLB8DrLybXFH8qFGZfLGz2aBM0=";
+        aarch64-linux = "sha256-brDWmEwRaRCzmVVqKrX4NWhIICEZulnepWpGMxk2gPE=";
+      };
     };
-in
-stdenv.mkDerivation {
-  inherit version src;
-
-  pname = "mihomo-party";
-
-  passthru.updateScript = ./update.sh;
 
   nativeBuildInputs = [
     dpkg
-    wrapGAppsHook3
+    makeWrapper
     autoPatchelfHook
   ];
 
@@ -64,8 +58,9 @@ stdenv.mkDerivation {
   installPhase = ''
     runHook preInstall
 
-    mkdir $out
-    cp -r opt/mihomo-party usr/share $out
+    mkdir -p $out/app
+    cp -r opt/mihomo-party $out/app/mihomo-party
+    cp -r usr/share $out/share
     substituteInPlace $out/share/applications/mihomo-party.desktop \
       --replace-fail "/opt/mihomo-party/mihomo-party" "mihomo-party"
 
@@ -74,14 +69,12 @@ stdenv.mkDerivation {
 
   preFixup = ''
     mkdir $out/bin
-    makeWrapper $out/mihomo-party/mihomo-party $out/bin/mihomo-party \
-      --prefix LD_LIBRARY_PATH : "${
-        lib.makeLibraryPath [
-          libGL
-        ]
-      }"
+    makeWrapper $out/app/mihomo-party/mihomo-party $out/bin/mihomo-party \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libGL ]}
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Another Mihomo GUI";
     homepage = "https://github.com/mihomo-party-org/mihomo-party";
diff --git a/pkgs/by-name/mi/mihomo-party/update.sh b/pkgs/by-name/mi/mihomo-party/update.sh
index 380b997c2512..406680fd0208 100755
--- a/pkgs/by-name/mi/mihomo-party/update.sh
+++ b/pkgs/by-name/mi/mihomo-party/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p bash nixVersions.latest curl coreutils jq common-updater-scripts
+#!nix-shell -i bash -p bash nix curl coreutils jq common-updater-scripts
 
 latestTag=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL https://api.github.com/repos/mihomo-party-org/mihomo-party/releases/latest | jq -r ".tag_name")
 latestVersion="$(expr "$latestTag" : 'v\(.*\)')"
