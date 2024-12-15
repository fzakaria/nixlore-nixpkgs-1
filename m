From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant-custom-components.homematicip_local: fail if Home Assistant is too old
Date: Sun, 15 Dec 2024 17:54:21 +0000
Message-ID: <365404.patch.d70e297ef7ad@nixpkgs.nixlore.dev>
In-Reply-To: <365404@nixpkgs.nixlore.dev>
References: <365404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365404/commits/d70e297ef7ad32038045617210dfe576fe3bfd43
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/homematicip_local/package.nix       | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix b/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
index b460d1748824..6c99b07f4c3a 100644
--- a/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
@@ -3,6 +3,7 @@
   buildHomeAssistantComponent,
   fetchFromGitHub,
   hahomematic,
+  home-assistant,
 }:
 
 buildHomeAssistantComponent rec {
@@ -17,6 +18,13 @@ buildHomeAssistantComponent rec {
     hash = "sha256-1ssmaX6G03i9KYgjCRMZqOG2apEZ0069fQnmVy2BVhA=";
   };
 
+  postPatch = ''
+    min_ha_version="$(sed -nr 's/^HMIP_LOCAL_MIN_HA_VERSION.*= "([0-9.]+)"$/\1/p' custom_components/homematicip_local/const.py)"
+    test \
+      "$(printf '%s\n' "$min_ha_version" "${home-assistant.version}" | sort -V | head -n1)" = "$min_ha_version" \
+      || (echo "error: only Home Assistant >= $min_ha_version is supported" && exit 1)
+  '';
+
   dependencies = [
     hahomematic
   ];
