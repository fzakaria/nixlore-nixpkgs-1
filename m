From: "Sumner Evans" <me@sumnerevans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heisenbridge: 1.15.0 -> 1.15.2
Date: Tue, 18 Mar 2025 16:24:28 +0000
Message-ID: <391009.patch.17c326eef2b7@nixpkgs.nixlore.dev>
In-Reply-To: <391009@nixpkgs.nixlore.dev>
References: <391009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391009/commits/17c326eef2b71220e854134754eeb3d69312e755
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/hifi/heisenbridge/releases/tag/v1.15.2

Also adds an update script to make automatic updates easier.

Signed-off-by: Sumner Evans <me@sumnerevans.com>
---
 pkgs/by-name/he/heisenbridge/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/he/heisenbridge/package.nix b/pkgs/by-name/he/heisenbridge/package.nix
index e6c8ca91c379..dcd4526ef5ce 100644
--- a/pkgs/by-name/he/heisenbridge/package.nix
+++ b/pkgs/by-name/he/heisenbridge/package.nix
@@ -1,18 +1,19 @@
 {
   lib,
   fetchFromGitHub,
+  nix-update-script,
   python3,
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "heisenbridge";
-  version = "1.15.0";
+  version = "1.15.2";
 
   src = fetchFromGitHub {
     owner = "hifi";
     repo = pname;
     tag = "v${version}";
-    sha256 = "sha256-4K6Sffu/yKHkcoNENbgpci2dbJVAH3vVkogcw/IYpnw=";
+    sha256 = "sha256-7zOpjIRYm+F8my+Gk/SXFIpzXMublPuzo93GpD8SxvU=";
   };
 
   postPatch = ''
@@ -30,6 +31,8 @@ python3.pkgs.buildPythonApplication rec {
     pytestCheckHook
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Bouncer-style Matrix-IRC bridge";
     homepage = "https://github.com/hifi/heisenbridge";
