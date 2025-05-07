From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.throttler: disable flaky tests
Date: Wed, 07 May 2025 01:56:50 +0000
Message-ID: <404809.patch.22071314a8d0@nixpkgs.nixlore.dev>
In-Reply-To: <404809@nixpkgs.nixlore.dev>
References: <404809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404809/commits/22071314a8d040380550a3b963038bbbd64bbd21
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As can be observed in:
https://hydra.nixos.org/build/295931321

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 pkgs/development/python-modules/throttler/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/throttler/default.nix b/pkgs/development/python-modules/throttler/default.nix
index 42e006f77b45..1e8983a02103 100644
--- a/pkgs/development/python-modules/throttler/default.nix
+++ b/pkgs/development/python-modules/throttler/default.nix
@@ -33,6 +33,11 @@ buildPythonPackage rec {
 
   pytestFlagsArray = [ "tests/" ];
 
+  disabledTestPaths = [
+    # time sensitive tests
+    "tests/test_execution_timer.py"
+  ];
+
   meta = with lib; {
     description = "Zero-dependency Python package for easy throttling with asyncio support";
     homepage = "https://github.com/uburuntu/throttler";
