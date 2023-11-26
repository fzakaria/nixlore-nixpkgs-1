From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python311Packages.warcio: add format
Date: Sun, 26 Nov 2023 09:19:17 +0000
Message-ID: <270077.patch.7e8ae9222a96@nixpkgs.nixlore.dev>
In-Reply-To: <270077@nixpkgs.nixlore.dev>
References: <270077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270077/commits/7e8ae9222a96a248d75f19e95c84c1e7b2d0669d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- disable on unsupported Python releases
---
 pkgs/development/python-modules/warcio/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/warcio/default.nix b/pkgs/development/python-modules/warcio/default.nix
index 8e38db90050e..3f29153c0a10 100644
--- a/pkgs/development/python-modules/warcio/default.nix
+++ b/pkgs/development/python-modules/warcio/default.nix
@@ -9,11 +9,15 @@
 , requests
 , wsgiprox
 , multidict
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "warcio";
   version = "1.7.4";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "webrecorder";
