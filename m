From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] home-assistant-custom-components.midea_ac_lan: switch to maintained fork
Date: Sun, 05 Jan 2025 14:48:38 +0000
Message-ID: <371146.patch.ecca060fd290@nixpkgs.nixlore.dev>
In-Reply-To: <371146@nixpkgs.nixlore.dev>
References: <371146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371146/commits/ecca060fd2903a9fb0156bb3fedc44fba7880670
X-GitHub-Login: yechielw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/midea_ac_lan/package.nix   | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/midea_ac_lan/package.nix b/pkgs/servers/home-assistant/custom-components/midea_ac_lan/package.nix
index 58b264b5e02b..7e2fbc3da940 100644
--- a/pkgs/servers/home-assistant/custom-components/midea_ac_lan/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/midea_ac_lan/package.nix
@@ -2,27 +2,27 @@
   lib,
   buildHomeAssistantComponent,
   fetchFromGitHub,
-  pycryptodome,
+  midea-local,
 }:
 
 buildHomeAssistantComponent rec {
-  owner = "georgezhao2010";
+  owner = "wuwentao";
   domain = "midea_ac_lan";
-  version = "0.3.22";
+  version = "0.6.5";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = domain;
-    rev = "v${version}";
-    hash = "sha256-xTnbA4GztHOE61QObEJbzUSdbuSrhbcJ280DUDdM+n4=";
+    tag = "v${version}";
+    hash = "sha256-BOKGALMrJg2zhcF6E874xaBpqNDivToCQhBP8kh4oJY=";
   };
 
-  dependencies = [ pycryptodome ];
+  dependencies = [ midea-local ];
 
   meta = with lib; {
     description = "Auto-configure and then control your Midea M-Smart devices (Air conditioner, Fan, Water heater, Washer, etc) via local area network";
-    homepage = "https://github.com/georgezhao2010/midea_ac_lan/";
-    changelog = "https://github.com/georgezhao2010/midea_ac_lan/releases/tag/v${version}";
+    homepage = "https://github.com/wuwentao/midea_ac_lan/";
+    changelog = "https://github.com/wuwentao/midea_ac_lan/releases/tag/v${version}";
     maintainers = with maintainers; [ k900 ];
     license = licenses.mit;
   };
