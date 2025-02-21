From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] python313Packages.karton-config-extractor: migrate to pythonRelaxDepsHook
Date: Fri, 21 Feb 2025 17:05:06 +0000
Message-ID: <383991.patch.d03134dc6f54@nixpkgs.nixlore.dev>
In-Reply-To: <383991@nixpkgs.nixlore.dev>
References: <383991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383991/commits/d03134dc6f54c4d5a83daab8132e31872e88b1fb
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/karton-config-extractor/default.nix       | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/karton-config-extractor/default.nix b/pkgs/development/python-modules/karton-config-extractor/default.nix
index cbdf4c060b70..36433de8852c 100644
--- a/pkgs/development/python-modules/karton-config-extractor/default.nix
+++ b/pkgs/development/python-modules/karton-config-extractor/default.nix
@@ -26,10 +26,7 @@ buildPythonPackage rec {
     malduck
   ];
 
-  postPatch = ''
-    substituteInPlace requirements.txt \
-      --replace "malduck==4.1.0" "malduck"
-  '';
+  pythonRelaxDeps = [ "malduck" ];
 
   # Project has no tests
   doCheck = false;
