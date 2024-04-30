From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/digital-ocean-config: prefer 'umask' over 'chmod'
Date: Tue, 30 Apr 2024 18:17:11 +0000
Message-ID: <308065.patch.624915925b2b@nixpkgs.nixlore.dev>
In-Reply-To: <308065@nixpkgs.nixlore.dev>
References: <308065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308065/commits/624915925b2ba9ba2f31bde25570ce9f32630a01
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/digital-ocean-config.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/digital-ocean-config.nix b/nixos/modules/virtualisation/digital-ocean-config.nix
index a38d2d15ab84..b18c623d9731 100644
--- a/nixos/modules/virtualisation/digital-ocean-config.nix
+++ b/nixos/modules/virtualisation/digital-ocean-config.nix
@@ -87,7 +87,6 @@ with lib;
               echo "metadata unavailable, trying again in 1s..."
               sleep 1
             done
-            chmod 600 $RUNTIME_DIRECTORY/v1.json
           '';
           environment = {
             DO_DELAY_ATTEMPTS_MAX = "10";
@@ -97,6 +96,7 @@ with lib;
             RemainAfterExit = true;
             RuntimeDirectory = "do-metadata";
             RuntimeDirectoryPreserve = "yes";
+            UMask = "177";
           };
           unitConfig = {
             ConditionPathExists = "!${doMetadataFile}";
