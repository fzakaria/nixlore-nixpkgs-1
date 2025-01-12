From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] python312Packages.zarr: don't test flaky tests
Date: Sun, 12 Jan 2025 17:52:35 +0000
Message-ID: <373248.patch.331df0c65b90@nixpkgs.nixlore.dev>
In-Reply-To: <373248@nixpkgs.nixlore.dev>
References: <373248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373248/commits/331df0c65b90b06334b3b45ea0a8c7aee700c028
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue might still be observed though:

https://github.com/zarr-developers/zarr-python/issues/2732
---
 pkgs/development/python-modules/zarr/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/zarr/default.nix b/pkgs/development/python-modules/zarr/default.nix
index a0c04bd166aa..2b15240576d6 100644
--- a/pkgs/development/python-modules/zarr/default.nix
+++ b/pkgs/development/python-modules/zarr/default.nix
@@ -70,6 +70,13 @@ buildPythonPackage rec {
     ++ moto.optional-dependencies.s3
     ++ moto.optional-dependencies.server
     ++ optional-dependencies.remote;
+  pytestFlagsArray = [
+    # Don't measure the time it takes for hypothesis related tests to succeed.
+    # See https://github.com/astropy/astropy/issues/17649 for a similar
+    # discussion, and see:
+    # https://github.com/zarr-developers/zarr-python/blob/v3.0.4/tests/conftest.py#L182C1-L187C2
+    "--hypothesis-profile=ci"
+  ];
 
   pythonImportsCheck = [ "zarr" ];
 
