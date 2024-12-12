From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/26] home-assistant-custom-components.average: 2.3.4 -> 2.4.0
Date: Thu, 12 Dec 2024 02:16:08 +0000
Message-ID: <364426.patch.6bc9bb876e51@nixpkgs.nixlore.dev>
In-Reply-To: <364426@nixpkgs.nixlore.dev>
References: <364426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364426/commits/6bc9bb876e5198657f76064a16274d2853f7797a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Limych/ha-average/releases/tag/2.4.0
---
 .../custom-components/average/package.nix             | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/average/package.nix b/pkgs/servers/home-assistant/custom-components/average/package.nix
index be381233a116..8c7e92d3e59c 100644
--- a/pkgs/servers/home-assistant/custom-components/average/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/average/package.nix
@@ -7,16 +7,21 @@
 buildHomeAssistantComponent rec {
   owner = "Limych";
   domain = "average";
-  version = "2.3.4";
+  version = "2.4.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "ha-average";
-    rev = version;
-    hash = "sha256-PfN2F1/ScVScXfh5jKQDZ6rK4XlqD9+YW8k4f4i3bk0=";
+    tag = version;
+    hash = "sha256-LISGpgfoVxdOeJ9LHzxf7zt49pbIJrLiPkNg/Mf1lxM=";
   };
 
+  postPatch = ''
+    sed -i "/pip>=/d" custom_components/average/manifest.json
+  '';
+
   meta = with lib; {
+    changelog = "https://github.com/Limych/ha-average/releases/tag/${version}";
     description = "Average Sensor for Home Assistant";
     homepage = "https://github.com/Limych/ha-average";
     maintainers = with maintainers; [ matthiasbeyer ];
