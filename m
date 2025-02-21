From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.paypalhttp: fix http header case issue
Date: Fri, 21 Feb 2025 01:43:30 +0000
Message-ID: <383810.patch.fd7567582546@nixpkgs.nixlore.dev>
In-Reply-To: <383810@nixpkgs.nixlore.dev>
References: <383810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383810/commits/fd7567582546877fce5577bfa8bdeea6e78a765e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/paypalhttp/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/paypalhttp/default.nix b/pkgs/development/python-modules/paypalhttp/default.nix
index 3563bb7454ee..4665571bc18a 100644
--- a/pkgs/development/python-modules/paypalhttp/default.nix
+++ b/pkgs/development/python-modules/paypalhttp/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
 
   # propagates
   pyopenssl,
@@ -25,6 +26,14 @@ buildPythonPackage rec {
     hash = "sha256-3ihcpYtpcejPkiyf4g4jveyNU6flQB2sv9EZ5Pd7tUc=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      # fix content-type header case sensitiyivy
+      url = "https://github.com/paypal/paypalhttp_python/commit/72609783230663b8e34c6f0384837db7b166c8f4.patch";
+      hash = "sha256-K2hO3XRrJ+Gm+rLtWRPy0E2syLS4RhNNHIA3w4xVYtY=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace tests/http_response_test.py \
       --replace-fail assertEquals assertEqual
