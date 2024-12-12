From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/26] home-assistant-custom-component.alarmo: clean up in patch phase
Date: Thu, 12 Dec 2024 02:16:03 +0000
Message-ID: <364426.patch.31a85b911599@nixpkgs.nixlore.dev>
In-Reply-To: <364426@nixpkgs.nixlore.dev>
References: <364426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364426/commits/31a85b9115990db5d4bb0c59347e16a688dabaa1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/alarmo/package.nix  | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/alarmo/package.nix b/pkgs/servers/home-assistant/custom-components/alarmo/package.nix
index ace6633a8c6e..be9a7de1b19e 100644
--- a/pkgs/servers/home-assistant/custom-components/alarmo/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/alarmo/package.nix
@@ -9,11 +9,6 @@ buildHomeAssistantComponent rec {
   domain = "alarmo";
   version = "1.10.4";
 
-  postInstall = ''
-    cd $out/custom_components/alarmo/frontend
-    ls . | grep -v dist | xargs rm -rf
-  '';
-
   src = fetchFromGitHub {
     owner = "nielsfaber";
     repo = "alarmo";
@@ -21,6 +16,10 @@ buildHomeAssistantComponent rec {
     hash = "sha256-/hNzGPckLHUX0mrBF3ugAXstrOc1mWdati+nRJCwldc=";
   };
 
+  postPatch = ''
+    find ./custom_components/alarmo/frontend -mindepth 1 -maxdepth 1 ! -name "dist" -exec rm -rf {} \;
+  '';
+
   meta = with lib; {
     changelog = "https://github.com/nielsfaber/alarmo/releases/tag/v${version}";
     description = "Alarm System for Home Assistant";
