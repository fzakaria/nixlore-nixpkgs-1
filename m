From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python312Packages.fabric: drop support for Python < 3.4
Date: Sun, 20 Oct 2024 17:07:22 +0000
Message-ID: <350059.patch.05a1fc032a38@nixpkgs.nixlore.dev>
In-Reply-To: <350059@nixpkgs.nixlore.dev>
References: <350059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350059/commits/05a1fc032a389bb72fa40d5a8ca7d6e270d6a609
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fabric/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/fabric/default.nix b/pkgs/development/python-modules/fabric/default.nix
index 981fa196d0f5..9ecbffaea457 100644
--- a/pkgs/development/python-modules/fabric/default.nix
+++ b/pkgs/development/python-modules/fabric/default.nix
@@ -24,12 +24,6 @@ buildPythonPackage rec {
     hash = "sha256-h4PKQuOwB28IsmkBqsa52bHxnEEAdOesz6uQLBhP9KM=";
   };
 
-  # only relevant to python < 3.4
-  postPatch = ''
-    substituteInPlace setup.py \
-        --replace ', "pathlib2"' ' '
-  '';
-
   nativeBuildInputs = [
     pypaInstallHook
     setuptoolsBuildHook
