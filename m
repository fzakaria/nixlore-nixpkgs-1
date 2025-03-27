From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] electron: 35+ header generation needs ELECTRON_OUT_DIR
Date: Thu, 27 Mar 2025 13:29:26 +0000
Message-ID: <393727.patch.9e97b2b0652f@nixpkgs.nixlore.dev>
In-Reply-To: <393727@nixpkgs.nixlore.dev>
References: <393727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393727/commits/9e97b2b0652f86ab42a8ddfb86612a1eb00413b0
X-GitHub-Login: jmmaloney4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/electron/electron/pull/44657
https://github.com/electron/electron/blob/e4bd0cd3dcc57cb6889f845c75952bf999cbf581/script/node/generate_node_headers.py#L34-L39

Co-authored-by: TomaSajt <62384384+TomaSajt@users.noreply.github.com>
Co-authored-by: Emily <git@emilylange.de>
(cherry picked from commit 112942f6140b936aae30699b35afd43ed70e13e2)
---
 pkgs/development/tools/electron/common.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
index a86c5a32df00..e596869cf58a 100644
--- a/pkgs/development/tools/electron/common.nix
+++ b/pkgs/development/tools/electron/common.nix
@@ -65,6 +65,13 @@ in
     hash = info.chromium_npm_hash;
   };
 
+  env =
+    base.env
+    // lib.optionalAttrs (lib.versionAtLeast info.version "35") {
+      # Needed for header generation in electron 35 and above
+      ELECTRON_OUT_DIR = "Release";
+    };
+
   src = null;
 
   patches =
