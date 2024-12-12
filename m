From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/26] home-assistant-custom-components.auth-header: 1.10-unstable-2024-02-26 -> 1.11
Date: Thu, 12 Dec 2024 02:16:07 +0000
Message-ID: <364426.patch.8fcc2a1e57b0@nixpkgs.nixlore.dev>
In-Reply-To: <364426@nixpkgs.nixlore.dev>
References: <364426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364426/commits/8fcc2a1e57b0d6a835c09d651b8b4c70bf6cb188
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/BeryJu/hass-auth-header/releases/tag/v1.11
---
 .../custom-components/auth-header/package.nix          | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/auth-header/package.nix b/pkgs/servers/home-assistant/custom-components/auth-header/package.nix
index e5ccefc1ffc4..0d8283d5ef5d 100644
--- a/pkgs/servers/home-assistant/custom-components/auth-header/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/auth-header/package.nix
@@ -7,19 +7,17 @@
 buildHomeAssistantComponent rec {
   owner = "BeryJu";
   domain = "auth_header";
-  version = "1.10-unstable-2024-02-26";
+  version = "1.11";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "hass-auth-header";
-    rev = "5923cb33b57a9d3c23513d54cc74b02ebd243409";
-    hash = "sha256-ZYd1EduzoljaY3OnpjsKEAwtf03435zJmZtgqzbdjjA=";
+    tag = "v${version}";
+    hash = "sha256-N2jEFyb/OWsO48rAuQBDHtQ5yKfIrGTcwlEb2P3LyVc=";
   };
 
-  # build step just runs linter
-  dontBuild = true;
-
   meta = with lib; {
+    changelog = "https://github.com/BeryJu/hass-auth-header/releases/tag/v${version}";
     description = "Home Assistant custom component which allows you to delegate authentication to a reverse proxy";
     homepage = "https://github.com/BeryJu/hass-auth-header";
     maintainers = with maintainers; [ mjm ];
