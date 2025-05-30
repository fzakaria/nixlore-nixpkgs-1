From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xvfb-run: fix and enable strictDeps
Date: Fri, 30 May 2025 19:10:57 +0000
Message-ID: <412449.patch.4416e7b0811a@nixpkgs.nixlore.dev>
In-Reply-To: <412449@nixpkgs.nixlore.dev>
References: <412449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412449/commits/4416e7b0811ad038afd696f6c9f7bda38beba5e4
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xvfb-run is a bash script.
---
 pkgs/tools/misc/xvfb-run/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/misc/xvfb-run/default.nix b/pkgs/tools/misc/xvfb-run/default.nix
index b5611fcbdfcc..5f55e49c2b2c 100644
--- a/pkgs/tools/misc/xvfb-run/default.nix
+++ b/pkgs/tools/misc/xvfb-run/default.nix
@@ -13,6 +13,7 @@
   coreutils,
   installShellFiles,
   xterm,
+  bashNonInteractive,
 }:
 stdenvNoCC.mkDerivation {
   pname = "xvfb-run";
@@ -30,6 +31,12 @@ stdenvNoCC.mkDerivation {
     installShellFiles
   ];
 
+  buildInputs = [
+    bashNonInteractive
+  ];
+
+  strictDeps = true;
+
   dontUnpack = true;
   dontBuild = true;
   dontConfigure = true;
