From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] home-assistant-custom-components.midea_ac_lan: add missed dependency
Date: Sat, 02 Nov 2024 21:00:11 +0000
Message-ID: <353216.patch.477ceefbf325@nixpkgs.nixlore.dev>
In-Reply-To: <353216@nixpkgs.nixlore.dev>
References: <353216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353216/commits/477ceefbf32509cf82238d7070e94c860f5d0406
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/midea_ac_lan/package.nix               | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/home-assistant/custom-components/midea_ac_lan/package.nix b/pkgs/servers/home-assistant/custom-components/midea_ac_lan/package.nix
index 7123389e8bc1..cef418c949f7 100644
--- a/pkgs/servers/home-assistant/custom-components/midea_ac_lan/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/midea_ac_lan/package.nix
@@ -1,6 +1,7 @@
 { lib
 , buildHomeAssistantComponent
 , fetchFromGitHub
+, pycryptodome
 }:
 
 buildHomeAssistantComponent rec {
@@ -15,6 +16,10 @@ buildHomeAssistantComponent rec {
     hash = "sha256-xTnbA4GztHOE61QObEJbzUSdbuSrhbcJ280DUDdM+n4=";
   };
 
+  propagatedBuildInputs = [
+    pycryptodome
+  ];
+
   meta = with lib; {
     description = "Auto-configure and then control your Midea M-Smart devices (Air conditioner, Fan, Water heater, Washer, etc) via local area network";
     homepage = "https://github.com/georgezhao2010/midea_ac_lan/";
