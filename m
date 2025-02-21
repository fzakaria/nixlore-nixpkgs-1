From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] pentestgpt: migrate to pythonRelaxDepsHook
Date: Fri, 21 Feb 2025 17:05:00 +0000
Message-ID: <383991.patch.93a249f882e5@nixpkgs.nixlore.dev>
In-Reply-To: <383991@nixpkgs.nixlore.dev>
References: <383991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383991/commits/93a249f882e514a193057832568c688c7f4ae563
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pentestgpt/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pe/pentestgpt/package.nix b/pkgs/by-name/pe/pentestgpt/package.nix
index 78f00e61c44d..cf2bdd3d487a 100644
--- a/pkgs/by-name/pe/pentestgpt/package.nix
+++ b/pkgs/by-name/pe/pentestgpt/package.nix
@@ -16,13 +16,12 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-m0R/kMmbr5Ixuqvw6ZRoaAGCnI3j86Iwk4+TYqv0WbU=";
   };
 
-  postPatch = ''
-    substituteInPlace requirements.txt \
-      --replace "playwright==1.28.0" "playwright" \
-      --replace "beautifulsoup4~=4.11.2" "" \
-      --replace "black" "" \
-      --replace "pytest" ""
-  '';
+  pythonRelaxDeps = [ "playwright" ];
+  pythonRemoveDeps = [
+    "beautifulsoup4"
+    "black"
+    "pytest"
+  ];
 
   propagatedBuildInputs = with python3.pkgs; [
     beautifulsoup4
