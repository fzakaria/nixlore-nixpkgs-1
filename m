From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] home-assistant-custom-components.sensi: 1.4.8 -> 2.1.2
Date: Fri, 08 Nov 2024 22:41:45 +0000
Message-ID: <354622.patch.c2c2d8df7325@nixpkgs.nixlore.dev>
In-Reply-To: <354622@nixpkgs.nixlore.dev>
References: <354622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354622/commits/c2c2d8df7325ebfc355ca34c7f1a0dd89e64e5e3
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/iprak/sensi/compare/v1.4.8...v2.1.2

Changelog: https://github.com/iprak/sensi/releases/tag/v2.1.2
---
 .../custom-components/sensi/package.nix             | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/sensi/package.nix b/pkgs/servers/home-assistant/custom-components/sensi/package.nix
index de0ef2a7f94d..ea6f4b0f1a05 100644
--- a/pkgs/servers/home-assistant/custom-components/sensi/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/sensi/package.nix
@@ -2,22 +2,27 @@
   lib,
   fetchFromGitHub,
   buildHomeAssistantComponent,
-  websockets,
+  python-socketio,
 }:
 buildHomeAssistantComponent rec {
   owner = "iprak";
   domain = "sensi";
-  version = "1.4.8";
+  version = "2.1.2";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = domain;
     tag = "v${version}";
-    hash = "sha256-qNvob0fqgrUMem8pL2Jabo6xFH5ZIuv7/Tk0LT18qbk=";
+    hash = "sha256-B55gFiSdWRnFMIs8vbL/euvtRcJNb5ue21RE3W5f7Ic=";
   };
 
+  postPatch = ''
+    substituteInPlace custom_components/sensi/manifest.json \
+      --replace-fail "==" ">="
+  '';
+
   dependencies = [
-    websockets
+    python-socketio
   ];
 
   meta = {
