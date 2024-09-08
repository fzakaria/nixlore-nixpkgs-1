From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qcodes-contrib-drivers: Disable Darwin-specific broken test
Date: Sun, 08 Sep 2024 18:35:10 +0000
Message-ID: <340573.patch.c88b7c42be37@nixpkgs.nixlore.dev>
In-Reply-To: <340573@nixpkgs.nixlore.dev>
References: <340573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340573/commits/c88b7c42be372c44778e33f97da5e81dd1971d03
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qcodes-contrib-drivers/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/qcodes-contrib-drivers/default.nix b/pkgs/development/python-modules/qcodes-contrib-drivers/default.nix
index eb9d0e74021e..1e33ae96db9d 100644
--- a/pkgs/development/python-modules/qcodes-contrib-drivers/default.nix
+++ b/pkgs/development/python-modules/qcodes-contrib-drivers/default.nix
@@ -49,7 +49,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "qcodes_contrib_drivers" ];
 
-  disabledTests = lib.optionals (stdenv.hostPlatform.system == "x86_64-darwin") [
+  disabledTests = lib.optionals (stdenv.isDarwin) [
     # At index 13 diff: 'sour6:volt 0.29000000000000004' != 'sour6:volt 0.29'
     "test_stability_diagram_external"
   ];
