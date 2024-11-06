From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] abiword: add update script
Date: Wed, 06 Nov 2024 18:38:18 +0000
Message-ID: <354064.patch.e908700248af@nixpkgs.nixlore.dev>
In-Reply-To: <354064@nixpkgs.nixlore.dev>
References: <354064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354064/commits/e908700248af9ba89a678645f5330851b3385de9
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ab/abiword/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ab/abiword/package.nix b/pkgs/by-name/ab/abiword/package.nix
index 87918b9e854f..9e9765b036a6 100644
--- a/pkgs/by-name/ab/abiword/package.nix
+++ b/pkgs/by-name/ab/abiword/package.nix
@@ -20,6 +20,7 @@
 , libxslt
 , goffice
 , wrapGAppsHook3
+, gitUpdater
 }:
 
 stdenv.mkDerivation rec {
@@ -77,6 +78,10 @@ stdenv.mkDerivation rec {
     ./autogen-common.sh
   '';
 
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "release-";
+  };
+
   meta = with lib; {
     description = "Word processing program, similar to Microsoft Word";
     mainProgram = "abiword";
