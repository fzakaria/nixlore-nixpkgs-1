From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lieer: 1.5 -> 1.6
Date: Fri, 25 Oct 2024 15:20:40 +0000
Message-ID: <351198.patch.8aed823543d4@nixpkgs.nixlore.dev>
In-Reply-To: <351198@nixpkgs.nixlore.dev>
References: <351198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351198/commits/8aed823543d439ae93982e0f68fddc05156fce05
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, added update script.
---
 pkgs/applications/networking/lieer/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/lieer/default.nix b/pkgs/applications/networking/lieer/default.nix
index 8c8932c91176..32f8d6663929 100644
--- a/pkgs/applications/networking/lieer/default.nix
+++ b/pkgs/applications/networking/lieer/default.nix
@@ -1,18 +1,21 @@
 { lib
 , fetchFromGitHub
 , python3Packages
+, nix-update-script
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "lieer";
-  version = "1.5";
+  version = "1.6";
   format = "setuptools";
 
+  passthru.updateScript = nix-update-script { };
+
   src = fetchFromGitHub {
     owner = "gauteh";
     repo = "lieer";
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-z3OGCjLsOi6K1udChlSih8X6e2qvT8kNhh2PWBGB9zU=";
+    sha256 = "sha256-U3+Y634oGmvIrvcbSKrrJ8PzLRsMoN0Fd/+d9WE1Q7U=";
   };
 
   propagatedBuildInputs = with python3Packages; [
