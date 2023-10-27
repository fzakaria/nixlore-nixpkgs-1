From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python311Packages.zigpy-cc: disable tests on python3.11
Date: Fri, 27 Oct 2023 13:00:16 +0000
Message-ID: <263783.patch.97b2d61dae93@nixpkgs.nixlore.dev>
In-Reply-To: <263783@nixpkgs.nixlore.dev>
References: <263783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263783/commits/97b2d61dae93e731d3ead10e99fc1f5f556a9371
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They use asynctest, which is incompatible with python 3.11.
---
 pkgs/development/python-modules/zigpy-cc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/zigpy-cc/default.nix b/pkgs/development/python-modules/zigpy-cc/default.nix
index 54c750d94bbf..505e152f087b 100644
--- a/pkgs/development/python-modules/zigpy-cc/default.nix
+++ b/pkgs/development/python-modules/zigpy-cc/default.nix
@@ -32,6 +32,8 @@ buildPythonPackage rec {
     zigpy
   ];
 
+  doCheck = pythonOlder "3.11"; # asynctest is unsupported on python3.11
+
   nativeCheckInputs = [
     asynctest
     pytest-asyncio
