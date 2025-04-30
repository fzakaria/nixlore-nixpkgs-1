From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python313Packages.mitmproxy-macos: 0.11.5 -> 0.12.3, remove things duplicated and in sync with mitmproxy-rs
Date: Wed, 30 Apr 2025 13:02:37 +0000
Message-ID: <403044.patch.d0a2d590d2b8@nixpkgs.nixlore.dev>
In-Reply-To: <403044@nixpkgs.nixlore.dev>
References: <403044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403044/commits/d0a2d590d2b88687b06a75b087ede9e1467204a0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mitmproxy/mitmproxy_rs/blob/v0.12.3/CHANGELOG.md
---
 pkgs/development/python-modules/mitmproxy-macos/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mitmproxy-macos/default.nix b/pkgs/development/python-modules/mitmproxy-macos/default.nix
index 16c0f3160649..caf00819f313 100644
--- a/pkgs/development/python-modules/mitmproxy-macos/default.nix
+++ b/pkgs/development/python-modules/mitmproxy-macos/default.nix
@@ -2,11 +2,12 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  mitmproxy-rs,
 }:
 
 buildPythonPackage rec {
   pname = "mitmproxy-macos";
-  version = "0.11.5";
+  inherit (mitmproxy-rs) version;
   format = "wheel";
 
   src = fetchPypi {
@@ -15,7 +16,7 @@ buildPythonPackage rec {
     format = "wheel";
     dist = "py3";
     python = "py3";
-    hash = "sha256-j3qqZGrMZLpHkKf01Gy5+/18sEEbm3pWfbBASGS/8o0=";
+    hash = "sha256-sNguT3p72v9+FU5XFLYV6p0fO6WvGYerPy68GINwbyA=";
   };
 
   # repo has no python tests
