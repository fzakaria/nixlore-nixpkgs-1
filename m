From: "Sam Willcocks" <sam@wlcx.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.scipy: Allow overriding runtime numpy version only
Date: Tue, 08 Apr 2025 15:56:37 +0000
Message-ID: <397157.patch.90636fedeea6@nixpkgs.nixlore.dev>
In-Reply-To: <397157@nixpkgs.nixlore.dev>
References: <397157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397157/commits/90636fedeea611b0871f0649b1de348f2bce11e9
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scipy/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index 4e152650f874..d2997f9ab7e5 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -39,6 +39,10 @@
 
   # Reverse dependency
   sage,
+
+  # Scipy built against numpy 2 results in a wheel that is compatible at runtime with
+  # numpy 1 AND 2. This enables dependents which only support numpy 1.x to work.
+  runtimeNumpy ? numpy,
 }:
 
 let
@@ -101,6 +105,7 @@ buildPythonPackage {
       pythran
       pkg-config
       setuptools
+      numpy
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       # Minimal version required according to:
@@ -118,7 +123,7 @@ buildPythonPackage {
     xsimd
   ];
 
-  dependencies = [ numpy ];
+  dependencies = [ runtimeNumpy ];
 
   __darwinAllowLocalNetworking = true;
 
