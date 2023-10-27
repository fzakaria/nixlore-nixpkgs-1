From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python311Packages.pymelcloud: disable tests on python3.11
Date: Fri, 27 Oct 2023 13:00:15 +0000
Message-ID: <263783.patch.a2d75f58eef4@nixpkgs.nixlore.dev>
In-Reply-To: <263783@nixpkgs.nixlore.dev>
References: <263783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263783/commits/a2d75f58eef41435ddc11aa4ca43fb519800465c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They use asynctest, which is unsupported on python 3.11.
---
 pkgs/development/python-modules/pymelcloud/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pymelcloud/default.nix b/pkgs/development/python-modules/pymelcloud/default.nix
index 079c7e31f140..ad4e529c528a 100644
--- a/pkgs/development/python-modules/pymelcloud/default.nix
+++ b/pkgs/development/python-modules/pymelcloud/default.nix
@@ -26,6 +26,8 @@ buildPythonPackage rec {
     aiohttp
   ];
 
+  doCheck = pythonOlder "3.11"; # asynctest is unsupported on python3.11
+
   nativeCheckInputs = [
     asynctest
     pytest-asyncio
