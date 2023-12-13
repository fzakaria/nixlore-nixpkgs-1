From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] python3Packages.urllib3: revert upstream commit to fix jupyter-server
Date: Wed, 13 Dec 2023 09:03:50 +0000
Message-ID: <273936.patch.778192f8424b@nixpkgs.nixlore.dev>
In-Reply-To: <273936@nixpkgs.nixlore.dev>
References: <273936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273936/commits/778192f8424b2b3887dd95bad745aac20445ef25
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this commit, part of 1.26.16, appears to break the tests of
jupyter-server
---
 pkgs/development/python-modules/urllib3/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/urllib3/default.nix b/pkgs/development/python-modules/urllib3/default.nix
index 286880bbd71a..1b1ab426b46b 100644
--- a/pkgs/development/python-modules/urllib3/default.nix
+++ b/pkgs/development/python-modules/urllib3/default.nix
@@ -4,6 +4,7 @@
 , buildPythonPackage
 , certifi
 , cryptography
+, fetchpatch
 , fetchPypi
 , idna
 , isPyPy
@@ -28,6 +29,15 @@ buildPythonPackage rec {
     hash = "sha256-+OzBu6VmdBNFfFKauVW/jGe0XbeZ0VkGYmFxnjKFgKA=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "revert-threadsafe-poolmanager.patch";
+      url = "https://github.com/urllib3/urllib3/commit/710114d7810558fd7e224054a566b53bb8601494.patch";
+      revert = true;
+      hash = "sha256-2O0y0Tij1QF4Hx5r+WMxIHDpXTBHign61AXLzsScrGo=";
+    })
+  ];
+
   # FIXME: remove backwards compatbility hack
   propagatedBuildInputs = passthru.optional-dependencies.brotli
     ++ passthru.optional-dependencies.socks;
