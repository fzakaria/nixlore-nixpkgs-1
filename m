From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] home-assistant-custom-components.homematicip_local: relax hahomematic
Date: Wed, 08 May 2024 18:38:27 +0000
Message-ID: <310177.patch.cfc108cc6180@nixpkgs.nixlore.dev>
In-Reply-To: <310177@nixpkgs.nixlore.dev>
References: <310177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310177/commits/cfc108cc6180cb91d5f20e6f9ba6f1fe37f53fdd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyhahomematic is maintained by the same person as homematicip_local
homematicip_local has simply a slightly different release cycle
---
 .../custom-components/homematicip_local/default.nix   | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/homematicip_local/default.nix b/pkgs/servers/home-assistant/custom-components/homematicip_local/default.nix
index f6dcd994719b..c92041fd30c1 100644
--- a/pkgs/servers/home-assistant/custom-components/homematicip_local/default.nix
+++ b/pkgs/servers/home-assistant/custom-components/homematicip_local/default.nix
@@ -16,9 +16,14 @@ buildHomeAssistantComponent rec {
     hash = "sha256-EJj9zmDdJ+T7yrANmRJuLRCSwvGLy2CkIBsO9H3LIs4=";
   };
 
-  dependencies = [
-    hahomematic
-  ];
+  postPatch = ''
+    # pyhahomematic is maintained by the same person as homematicip_local
+    # homematicip_local has simply a slightly different release cycle
+    substituteInPlace custom_components/homematicip_local/manifest.json \
+      --replace-fail "hahomematic==" "hahomematic>="
+  '';
+
+  dependencies = [ hahomematic ];
 
   meta = {
     changelog = "https://github.com/danielperna84/custom_homematic/blob/${version}/changelog.md";
