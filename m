From: "Henry-Hiles" <henry@henryhiles.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/livekit: Fix docs issues
Date: Sun, 04 May 2025 01:55:30 +0000
Message-ID: <404032.patch.f2cdf605c335@nixpkgs.nixlore.dev>
In-Reply-To: <404032@nixpkgs.nixlore.dev>
References: <404032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404032/commits/f2cdf605c335dcd155a5f1f3d6ce825a0863f927
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/livekit.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/livekit.nix b/nixos/modules/services/networking/livekit.nix
index b34fc3b61d86..523e84094ebd 100644
--- a/nixos/modules/services/networking/livekit.nix
+++ b/nixos/modules/services/networking/livekit.nix
@@ -12,7 +12,7 @@ in
 {
   meta.maintainers = with lib.maintainers; [ quadradical ];
   options.services.livekit = {
-    enable = lib.mkEnableOption "Enable the livekit server";
+    enable = lib.mkEnableOption "the livekit server";
     package = lib.mkPackageOption pkgs "livekit" { };
 
     keyFile = lib.mkOption {
@@ -20,10 +20,9 @@ in
       description = ''
         LiveKit key file holding one or multiple application secrets. Use `livekit-server generate-keys` to generate a random key name and secret.
 
-        The file should have the format `<keyname>: <secret>`. Example:
-        ```
-          lk-jwt-service: f6lQGaHtM5HfgZjIcec3cOCRfiDqIine4CpZZnqdT5cE
-        ```
+        The file should have the format `<keyname>: <secret>`.
+        Example:
+        `lk-jwt-service: f6lQGaHtM5HfgZjIcec3cOCRfiDqIine4CpZZnqdT5cE`
 
         Individual key/secret pairs need to be passed to clients to connect to this instance.
       '';
