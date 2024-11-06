From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/66] python312Packages.directv: disable failing test
Date: Wed, 06 Nov 2024 22:20:01 +0000
Message-ID: <354094.patch.a71792511cbf@nixpkgs.nixlore.dev>
In-Reply-To: <354094@nixpkgs.nixlore.dev>
References: <354094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354094/commits/a71792511cbf1f8ac7fae85c2ef47eac8aedad94
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test is outdated and does not work with recent aiohttp versions.
---
 pkgs/development/python-modules/directv/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/directv/default.nix b/pkgs/development/python-modules/directv/default.nix
index 66526a2d0975..43a1a1d0e655 100644
--- a/pkgs/development/python-modules/directv/default.nix
+++ b/pkgs/development/python-modules/directv/default.nix
@@ -32,6 +32,11 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  disabledTests = [
+    #  ValueError: Host '#' cannot contain '#' (at position 0)
+    "test_client_error"
+  ];
+
   pythonImportsCheck = [ "directv" ];
 
   meta = with lib; {
