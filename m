From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/22] python3Packages.trustme: fetch sources from github
Date: Thu, 10 Dec 2026 21:06:13 +0000
Message-ID: <600497.patch.035e01c834f0@nixpkgs.nixlore.dev>
In-Reply-To: <600497@nixpkgs.nixlore.dev>
References: <600497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600497/commits/035e01c834f0ae6800a4b8e87ea1a1412c595eb2
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210210613.qFe_MoQct91A5ofhgAcWg505GJpsltlpVMxWtylkt_Y@z>

thanks to release mishaps, 1.3.0 never made it to pypi.
https://redirect.github.com/python-trio/trustme/issues/723
---
 .../development/python-modules/trustme/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/trustme/default.nix b/pkgs/development/python-modules/trustme/default.nix
index 950103d9058e..21738ca453b4 100644
--- a/pkgs/development/python-modules/trustme/default.nix
+++ b/pkgs/development/python-modules/trustme/default.nix
@@ -1,8 +1,8 @@
 {
   lib,
   buildPythonPackage,
+  fetchFromGitHub,
   cryptography,
-  fetchPypi,
   hatchling,
   idna,
   pyopenssl,
@@ -10,14 +10,16 @@
   service-identity,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "trustme";
   version = "1.2.1";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-ZSi6K7x/LbQfM4JcjdE+Pj650zS6D5CXE8jDE59K5H8=";
+  src = fetchFromGitHub {
+    owner = "python-trio";
+    repo = "trustme";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-x8Dx+/PMfeyP/WJdVvAfuMcVprYQLlCetekVh8IBU8I=";
   };
 
   build-system = [ hatchling ];
@@ -47,4 +49,4 @@ buildPythonPackage rec {
       asl20
     ];
   };
-}
+})
