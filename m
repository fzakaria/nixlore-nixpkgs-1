From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.stable-baselines3: 2.4.0 -> 2.4.1-unstable-2025-01-07
Date: Sun, 12 Jan 2025 18:21:05 +0000
Message-ID: <373253.patch.617a55ad7994@nixpkgs.nixlore.dev>
In-Reply-To: <373253@nixpkgs.nixlore.dev>
References: <373253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373253/commits/617a55ad79946346f344064962d3d2071ce25706
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/DLR-RM/stable-baselines3/compare/refs/tags/v2.4.0...b7c64a1aa4dd2fd3efed96e7a9ddb4d1f5c96112

Changelog:
https://github.com/DLR-RM/stable-baselines3/releases/tag/v2.4.1
---
 .../python-modules/stable-baselines3/default.nix          | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/stable-baselines3/default.nix b/pkgs/development/python-modules/stable-baselines3/default.nix
index 9900e7e008bd..a9d784707886 100644
--- a/pkgs/development/python-modules/stable-baselines3/default.nix
+++ b/pkgs/development/python-modules/stable-baselines3/default.nix
@@ -22,14 +22,16 @@
 }:
 buildPythonPackage rec {
   pname = "stable-baselines3";
-  version = "2.4.0";
+  # TODO: To this date, the latest release (2.4.1) is not compatible with numpy 2 and does not build
+  # successfully on nixpkgs
+  version = "2.4.1-unstable-2025-01-07";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "DLR-RM";
     repo = "stable-baselines3";
-    tag = "v${version}";
-    hash = "sha256-OFmjAkUS0wrns5CkWjqR7zTjKLVPI/NrpVIKJhLAwYM=";
+    rev = "b7c64a1aa4dd2fd3efed96e7a9ddb4d1f5c96112";
+    hash = "sha256-oyTOBRZsKkhhGKwwBN9HCV0t8+MkJYpWsTRdS+upMeI=";
   };
 
   build-system = [ setuptools ];
