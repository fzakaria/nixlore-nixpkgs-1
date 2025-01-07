From: "Neal Fennimore" <hi@neal.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] home-assistant-custom-components.frigate: 5.3.0 -> 5.6.0
Date: Tue, 07 Jan 2025 17:38:13 +0000
Message-ID: <371866.patch.a1b81aeaeede@nixpkgs.nixlore.dev>
In-Reply-To: <371866@nixpkgs.nixlore.dev>
References: <371866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371866/commits/a1b81aeaeede33d426639503acda33be3faf5370
X-GitHub-Login: nealfennimore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/frigate/package.nix            | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/frigate/package.nix b/pkgs/servers/home-assistant/custom-components/frigate/package.nix
index 11a7d1fcd93a..20204d1b7fa9 100644
--- a/pkgs/servers/home-assistant/custom-components/frigate/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/frigate/package.nix
@@ -3,21 +3,25 @@
   fetchFromGitHub,
   buildHomeAssistantComponent,
   pytz,
+  hass-web-proxy-lib,
 }:
 
 buildHomeAssistantComponent rec {
   owner = "blakeblackshear";
   domain = "frigate";
-  version = "5.4.0";
+  version = "5.6.0";
 
   src = fetchFromGitHub {
     owner = "blakeblackshear";
     repo = "frigate-hass-integration";
-    rev = "v${version}";
-    hash = "sha256-V2Y+xUAA/Lu7u82WUlUI5CFi9SGWe6ocVQtlXeVg2ZA=";
+    tag = "v${version}";
+    hash = "sha256-rwPJdTN7UrFM7GaKfX2veYxmr2XodvaprNcjjVO/ciI=";
   };
 
-  dependencies = [ pytz ];
+  dependencies = [
+    pytz
+    hass-web-proxy-lib
+  ];
 
   dontBuild = true;
 
