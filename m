From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/99] python313Packages.ipfshttpclient: migrate to pytest-cov-stub
Date: Mon, 02 Jun 2025 04:03:02 +0000
Message-ID: <413119.patch.b1bd276ea763@nixpkgs.nixlore.dev>
In-Reply-To: <413119@nixpkgs.nixlore.dev>
References: <413119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413119/commits/b1bd276ea76366f0fc430b2b30daaf056b690649
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ipfshttpclient/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/ipfshttpclient/default.nix b/pkgs/development/python-modules/ipfshttpclient/default.nix
index 263870816dab..06b95c8d12d9 100644
--- a/pkgs/development/python-modules/ipfshttpclient/default.nix
+++ b/pkgs/development/python-modules/ipfshttpclient/default.nix
@@ -71,8 +71,6 @@ buildPythonPackage rec {
     substituteInPlace test/functional/test_other.py \
       --replace 'import ipfshttpclient' 'import ipfshttpclient; import pytest' \
       --replace 'assert ipfs_is_available' 'pytest.skip("Unknown test failure with IPFS >=0.11.0"); assert ipfs_is_available'
-    substituteInPlace test/run-tests.py \
-      --replace '--cov-fail-under=90' '--cov-fail-under=75'
   '';
 
   checkPhase = ''
