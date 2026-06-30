From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mullvad-vpn: build from source, inherit mullvad version
Date: Tue, 30 Jun 2026 12:55:56 +0000
Message-ID: <414831.c4843696565@nixpkgs.nixlore.dev>
In-Reply-To: <414831@nixpkgs.nixlore.dev>
References: <414831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414831#issuecomment-4843696565
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aktaboot, i had the day off, so i took the liberty of fixing the build. I got it building and cleaned it up a little bit :)
```
diff --git a/pkgs/by-name/mu/mullvad-vpn/distribution.cjs.patch b/pkgs/by-name/mu/mullvad-vpn/distribution.cjs.patch
index 02be611dd6..4c900f7838 100644
--- a/pkgs/by-name/mu/mullvad-vpn/distribution.cjs.patch
+++ b/pkgs/by-name/mu/mullvad-vpn/distribution.cjs.patch
@@ -10,11 +10,10 @@
      extraResources: [
        { from: distAssets('ca.crt'), to: '.' },
        { from: distAssets('relays/relays.json'), to: '.' },
-@@ -170,12 +171,7 @@ function newConfig() {
- 
+@@ -180,11 +181,7 @@
      linux: {
        target: [
--        {
+         {
 -          target: 'deb',
 -          arch: getLinuxTargetArch(),
 -        },
diff --git a/pkgs/by-name/mu/mullvad-vpn/package.nix b/pkgs/by-name/mu/mullvad-vpn/package.nix
index a3719d1514..33ebf22e17 100644
--- a/pkgs/by-name/mu/mullvad-vpn/package.nix
+++ b/pkgs/by-name/mu/mullvad-vpn/package.nix
@@ -7,15 +7,21 @@
   electron,
   mullvad,
   nodejs_22,
+  makeDesktopItem,
 }:
-buildNpmPackage rec {
+buildNpmPackage (finalAttrs: {
   pname = "mullvad-vpn";
   inherit (mullvad) src version;
   nodejs = nodejs_22;
+  # npmRoot = "desktop";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  enableParallelBuilding = true;
 
   patches = [
     (replaceVars ./distribution.cjs.patch {
-      inherit version;
+      inherit (finalAttrs) version;
       electron-dist = electron.dist;
     })
     # ./management-interface-build.sh.patch
@@ -27,15 +33,11 @@
 
   npmDepsHash = "sha256-hPH4xm6wZ7gGUMs6GiOEv1TgURU2Tmfq5bnWwDxcYrs=";
 
-  npmFlags = [ "--ignore-scripts" ];
-
   nativeBuildInputs = [
     makeWrapper
     grpc-tools
   ];
 
-  makeCacheWritable = true;
-
   buildInputs = [
     electron
   ];
@@ -54,7 +56,8 @@
   # FIXME Hack: For some reason the build works fine on the 2nd attempt
   buildPhase = ''
     npm -w windows-utils run build-typescript
-    npm -w management-interface run build
+    npm -w nseventforwarder run build-typescript
+    # npm -w management-interface run build
     npm -w mullvad-vpn run pack:linux
   '';
 
@@ -75,30 +78,28 @@
     runHook postInstall
   '';
 
-  postInstall = ''
-    mkdir -p $out/share/applications
-
-    cat > $out/share/applications/${pname}.desktop <<EOF
-    [Desktop Entry]
-    Type=Application
-    Icon=$out/share/mullvad-vpn/resources/icon.svg
-    Exec=$out/bin/mullvad-vpn
-    Name=Mullvad VPN
-    GenericName=VPN Client
-    Categories=Application;Other;
-    EOF
-  '';
+  deskTopItem = makeDesktopItem {
+    name = "Mullvad VPN";
+    genericName = "VPN Client";
+    desktopName = "Mullvad Vpn";
+    icon = "mullvad-vpn";
+    exec = "mullvad-vpn";
+    categories = [
+      "Application"
+    ];
+  };
 
   meta = {
+    mainProgram = "mullvad-vpn";
     homepage = "https://github.com/mullvad/mullvadvpn-app";
     description = "Client for Mullvad VPN";
-    changelog = "https://github.com/mullvad/mullvadvpn-app/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/mullvad/mullvadvpn-app/blob/${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.gpl3Only;
     inherit (electron.meta) platforms;
     maintainers = with lib.maintainers; [
-      Br1ght0ne
-      ymarkus
-      ataraxiasjel
+      jackr
+      airone01
+      sigmasquadron
     ];
   };
-}
+})

```
