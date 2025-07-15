From: "9R" <git@9-r.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.moonraker: 1.8.0 -> 1.10.0
Date: Tue, 15 Jul 2025 14:57:54 +0000
Message-ID: <425462.patch.912caff7dac6@nixpkgs.nixlore.dev>
In-Reply-To: <425462@nixpkgs.nixlore.dev>
References: <425462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425462/commits/912caff7dac6dca43c0eb2f08ac3bd9f6eef3561
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

release notes 1.9.0:
https://github.com/marcolivierarsenault/moonraker-home-assistant/releases/tag/1.9.0
release notes 1.10.0;
https://github.com/marcolivierarsenault/moonraker-home-assistant/releases/tag/1.10.0
---
 .../custom-components/moonraker/package.nix    | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/moonraker/package.nix b/pkgs/servers/home-assistant/custom-components/moonraker/package.nix
index b7658ccef9b7..1b4cba4f28bb 100644
--- a/pkgs/servers/home-assistant/custom-components/moonraker/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/moonraker/package.nix
@@ -1,29 +1,39 @@
 {
   lib,
-  fetchFromGitHub,
   buildHomeAssistantComponent,
+  fetchFromGitHub,
+  pytestCheckHook,
+  pytest-cov-stub,
+  pytest-homeassistant-custom-component,
+
+  # dependency
   moonraker-api,
 }:
 
 buildHomeAssistantComponent rec {
   owner = "marcolivierarsenault";
   domain = "moonraker";
-  version = "1.8.0";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "marcolivierarsenault";
     repo = "moonraker-home-assistant";
     tag = version;
-    hash = "sha256-FamZ4MvfWzynTpAKCMnABsX6h1+nB4jAOkO386J02OM=";
+    hash = "sha256-U4vjWFUZlxRPIrK9YXuYzPCMAjdQGoPXewmDessWh+c=";
   };
 
   dependencies = [
     moonraker-api
   ];
 
+  nativeCheckInputs = [
+    pytest-homeassistant-custom-component
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
   #skip phases with nothing to do
   dontConfigure = true;
-  doCheck = false;
 
   meta = with lib; {
     changelog = "https://github.com/marcolivierarsenault/moonraker-home-assistant/releases/tag/${version}";
