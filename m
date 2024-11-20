From: "Jairo Llopis" <yajo.sk8@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] element-web: enable element call
Date: Wed, 20 Nov 2024 09:17:31 +0000
Message-ID: <357511.patch.d32d59ac450e@nixpkgs.nixlore.dev>
In-Reply-To: <357511@nixpkgs.nixlore.dev>
References: <357511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357511/commits/d32d59ac450e36743ae45215068d5d87cd3a333d
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/element-hq/element-web/pull/28491 and https://discourse.nixos.org/t/element-call-not-enabled-in-element-desktop/56077/3?u=yajo
---
 .../instant-messengers/element/element-web.nix         | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/element/element-web.nix b/pkgs/applications/networking/instant-messengers/element/element-web.nix
index 1bfea7162dde..a03b9263aee2 100644
--- a/pkgs/applications/networking/instant-messengers/element/element-web.nix
+++ b/pkgs/applications/networking/instant-messengers/element/element-web.nix
@@ -12,8 +12,14 @@
 let
   pinData = import ./pin.nix;
   inherit (pinData.hashes) webSrcHash webYarnHash;
-  noPhoningHome = {
+  extraConfig = {
     disable_guests = true; # disable automatic guest account registration at matrix.org
+    features = {
+      # HACK https://github.com/element-hq/element-web/pull/28491
+      feature_video_rooms = true;
+      feature_group_calls = true;
+      feature_element_call_video_rooms = true;
+    };
   };
 in
 stdenv.mkDerivation (finalAttrs: builtins.removeAttrs pinData [ "hashes" ] // {
@@ -69,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: builtins.removeAttrs pinData [ "hashes" ] // {
     cp -R webapp $out
     tar --extract --to-stdout --file ${jitsi-meet.src} jitsi-meet/libs/external_api.min.js > $out/jitsi_external_api.min.js
     echo "${finalAttrs.version}" > "$out/version"
-    jq -s '.[0] * $conf' "config.sample.json" --argjson "conf" '${builtins.toJSON noPhoningHome}' > "$out/config.json"
+    jq -s '.[0] * $conf' "config.sample.json" --argjson "conf" '${builtins.toJSON extraConfig}' > "$out/config.json"
 
     runHook postInstall
   '';
