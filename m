From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 90/96] python313Packages.music-assistant-models: 1.1.17 -> 1.1.3
Date: Wed, 05 Feb 2025 19:52:09 +0000
Message-ID: <379685.patch.ee972c552025@nixpkgs.nixlore.dev>
In-Reply-To: <379685@nixpkgs.nixlore.dev>
References: <379685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379685/commits/ee972c5520256c22c402ec4bf3bb75f645365704
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Revert back to a version compatible with music-assistant-client.
---
 .../music-assistant-models/default.nix              | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/music-assistant-models/default.nix b/pkgs/development/python-modules/music-assistant-models/default.nix
index 53b569f33c6e..c1634a547b21 100644
--- a/pkgs/development/python-modules/music-assistant-models/default.nix
+++ b/pkgs/development/python-modules/music-assistant-models/default.nix
@@ -13,18 +13,21 @@
   # tests
   pytestCheckHook,
   pytest-cov-stub,
+
+  # reverse dependencies
+  music-assistant-client,
 }:
 
 buildPythonPackage rec {
   pname = "music-assistant-models";
-  version = "1.1.17";
+  version = "1.1.3"; # Must be compatible with music-assistant-client package
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "models";
-    tag = version;
-    hash = "sha256-ggP5swX0MWjWqc2H/cbx/sbHhVHLTImJsocX5ZkHB0s=";
+    tag = "v${version}";
+    hash = "sha256-FbnwUfAwCwwBKqEUtb2ZBxHehFwJdr9YkuWKox018BY=";
   };
 
   postPatch = ''
@@ -48,6 +51,10 @@ buildPythonPackage rec {
     "music_assistant_models"
   ];
 
+  passthru.tests = {
+    inherit music-assistant-client;
+  };
+
   meta = {
     description = "Models used by Music Assistant (shared by client and server";
     homepage = "https://github.com/music-assistant/models";
