From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] python313Packages.intake-parquet: migrate to pythonRelaxDepsHook
Date: Fri, 21 Feb 2025 17:05:05 +0000
Message-ID: <383991.patch.5974ac738f73@nixpkgs.nixlore.dev>
In-Reply-To: <383991@nixpkgs.nixlore.dev>
References: <383991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383991/commits/5974ac738f73610b63397c6eff43b037267b7296
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/intake-parquet/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/intake-parquet/default.nix b/pkgs/development/python-modules/intake-parquet/default.nix
index 57559af6d9a1..a9503eddcfaf 100644
--- a/pkgs/development/python-modules/intake-parquet/default.nix
+++ b/pkgs/development/python-modules/intake-parquet/default.nix
@@ -26,14 +26,13 @@ buildPythonPackage rec {
   };
 
   postPatch = ''
-    # Break circular dependency
-    substituteInPlace requirements.txt \
-      --replace-fail "intake" ""
-
     # Remove vendorized versioneer.py
     rm versioneer.py
   '';
 
+  # Break circular dependency
+  pythonRemoveDeps = [ "intake" ];
+
   build-system = [
     setuptools
     versioneer
