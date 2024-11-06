From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 60/66] python312Packages.denonavr: fix tests
Date: Wed, 06 Nov 2024 22:20:04 +0000
Message-ID: <354094.patch.e40b41cc5f79@nixpkgs.nixlore.dev>
In-Reply-To: <354094@nixpkgs.nixlore.dev>
References: <354094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354094/commits/e40b41cc5f790ae2d609aba2aa37ffc0f578ee5d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes the tests compatible with pytest-httpx 0.32.0.
---
 pkgs/development/python-modules/denonavr/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/denonavr/default.nix b/pkgs/development/python-modules/denonavr/default.nix
index 771e615eca46..4c668367fb00 100644
--- a/pkgs/development/python-modules/denonavr/default.nix
+++ b/pkgs/development/python-modules/denonavr/default.nix
@@ -6,6 +6,7 @@
   buildPythonPackage,
   defusedxml,
   fetchFromGitHub,
+  fetchpatch2,
   ftfy,
   httpx,
   netifaces,
@@ -31,6 +32,14 @@ buildPythonPackage rec {
     hash = "sha256-/K2pz3B4H205grDeuMWZmEeA4wJqKhP0XdpmbqFguTM=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "pytest-httpx-compat.patch";
+      url = "https://github.com/ol-iver/denonavr/commit/5320aadae91135a8c208c83d82688ddf26eb6498.patch";
+      hash = "sha256-F9R5GJ1XK3lHWLY+OgzKu3+xCosK3nX4EII9J1jhlys=";
+    })
+  ];
+
   pythonRelaxDeps = [ "defusedxml" ];
 
   build-system = [ setuptools ];
