From: "Andrew Kvalheim" <andrew@kvalhe.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.matrix-nio: relax dependency aiohttp-socks
Date: Fri, 23 Aug 2024 00:21:28 +0000
Message-ID: <336651.patch.7dee8510a83a@nixpkgs.nixlore.dev>
In-Reply-To: <336651@nixpkgs.nixlore.dev>
References: <336651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336651/commits/7dee8510a83a73c9e4a3d2f93c3eb3afb490ad58
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

matrix-nio specifies aiohttp-socks@^0.8.4 but nixpkgs provides 0.9.0.
The changes introduced in 0.9.0 are internal and compatible with
matrix-nio, so nixpkgs may simply relax the version specification.
matrix-nio/matrix-nio#516 proposes to do the same upstream.
---
 pkgs/development/python-modules/matrix-nio/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/matrix-nio/default.nix b/pkgs/development/python-modules/matrix-nio/default.nix
index ce9aded24b3b..6e28fe1cffef 100644
--- a/pkgs/development/python-modules/matrix-nio/default.nix
+++ b/pkgs/development/python-modules/matrix-nio/default.nix
@@ -65,6 +65,10 @@ buildPythonPackage rec {
     unpaddedbase64
   ];
 
+  pythonRelaxDeps = [
+    "aiohttp-socks" # Pending matrix-nio/matrix-nio#516
+  ];
+
   passthru.optional-dependencies = {
     e2e = [
       atomicwrites
