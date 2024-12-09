From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant-custom-components.miele: 2024.8.1 -> 2024.11.1
Date: Mon, 09 Dec 2024 14:32:04 +0000
Message-ID: <363592.patch.63fad607bab8@nixpkgs.nixlore.dev>
In-Reply-To: <363592@nixpkgs.nixlore.dev>
References: <363592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363592/commits/63fad607bab813592356d22f6a29743a50d83956
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/astrandb/miele/compare/refs/tags/v2024.8.1...v2024.11.1

Changelog: https://github.com/astrandb/miele/releases/tag/v2024.11.1
---
 .../home-assistant/custom-components/miele/package.nix   | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/miele/package.nix b/pkgs/servers/home-assistant/custom-components/miele/package.nix
index 3b05b714a891..fa39e514ff5b 100644
--- a/pkgs/servers/home-assistant/custom-components/miele/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/miele/package.nix
@@ -5,19 +5,20 @@
   flatdict,
   pymiele,
 }:
+
 buildHomeAssistantComponent rec {
   owner = "astrandb";
   domain = "miele";
-  version = "2024.8.1";
+  version = "2024.11.1";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = domain;
     rev = "refs/tags/v${version}";
-    hash = "sha256-XwaOQJvosCUXMZYrKX7sMWJIrMx36RhuVYUq163vvNg=";
+    hash = "sha256-fM/ARQ4wJt2/vIVsdWpAur/YWPvBH5fOPYqiaz4DxzU=";
   };
 
-  propagatedBuildInputs = [
+  dependencies = [
     flatdict
     pymiele
   ];
@@ -29,7 +30,7 @@ buildHomeAssistantComponent rec {
     changelog = "https://github.com/astrandb/miele/releases/tag/v${version}";
     description = "Modern integration for Miele devices in Home Assistant";
     homepage = "https://github.com/astrandb/miele";
-    maintainers = with maintainers; [jamiemagee];
+    maintainers = with maintainers; [ jamiemagee ];
     license = licenses.mit;
   };
 }
