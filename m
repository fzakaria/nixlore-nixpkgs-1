From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] home-assistant-custom-components.smartir: 1.17.9 -> 1.18.0
Date: Thu, 06 Mar 2025 03:41:53 +0000
Message-ID: <387487.patch.44bf7f8725bd@nixpkgs.nixlore.dev>
In-Reply-To: <387487@nixpkgs.nixlore.dev>
References: <387487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387487/commits/44bf7f8725bd657606e89de44dd53b02c941332c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As upstream is not responding to the patch that migrates version
comparison to the packaging library, let's go with distutils for now, so
we don't have to update the patch.
---
 .../custom-components/smartir/package.nix     | 20 +++++--------------
 1 file changed, 5 insertions(+), 15 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/smartir/package.nix b/pkgs/servers/home-assistant/custom-components/smartir/package.nix
index 6735dd530676..dcbe0491b049 100644
--- a/pkgs/servers/home-assistant/custom-components/smartir/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/smartir/package.nix
@@ -2,36 +2,26 @@
   lib,
   buildHomeAssistantComponent,
   fetchFromGitHub,
-  fetchpatch,
   aiofiles,
-  broadlink,
+  distutils,
   nix-update-script,
 }:
 
 buildHomeAssistantComponent rec {
   owner = "smartHomeHub";
   domain = "smartir";
-  version = "1.17.9";
+  version = "1.18.0";
 
   src = fetchFromGitHub {
     owner = "smartHomeHub";
     repo = "SmartIR";
-    rev = version;
-    hash = "sha256-E6TM761cuaeQzlbjA+oZ+wt5HTJAfkF2J3i4P1Wbuic=";
+    tag = version;
+    hash = "sha256-Sy1wxVUApKWm9TlDia2Gwd+mIi7WbDkzJrAtyb0tTbM=";
   };
 
-  patches = [
-    # Replace distutils.version.StrictVersion with packaging.version.Version
-    # https://github.com/smartHomeHub/SmartIR/pull/1250
-    (fetchpatch {
-      url = "https://github.com/smartHomeHub/SmartIR/commit/1ed8ef23a8f7b9dcae75721eeab8d5f79013b851.patch";
-      hash = "sha256-IhdnTDtUa7mS+Vw/+BqfqWIKK4hbshbVgJNjfKjgAvI=";
-    })
-  ];
-
   dependencies = [
     aiofiles
-    broadlink
+    distutils
   ];
 
   dontBuild = true;
