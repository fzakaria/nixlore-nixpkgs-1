From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.moviepy: increase test timeout to 600s
Date: Thu, 27 Feb 2025 21:54:56 +0000
Message-ID: <385647.patch.5cf014471f83@nixpkgs.nixlore.dev>
In-Reply-To: <385647@nixpkgs.nixlore.dev>
References: <385647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385647/commits/5cf014471f831bae48e05f806b450b3f4b0ecd7e
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix https://github.com/NixOS/nixpkgs/issues/385450
---
 pkgs/development/python-modules/moviepy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/moviepy/default.nix b/pkgs/development/python-modules/moviepy/default.nix
index 16fb3111c608..272eb3ad8843 100644
--- a/pkgs/development/python-modules/moviepy/default.nix
+++ b/pkgs/development/python-modules/moviepy/default.nix
@@ -71,8 +71,8 @@ buildPythonPackage rec {
     pytestCheckHook
   ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
-  # See https://github.com/NixOS/nixpkgs/issues/381908.
-  pytestFlagsArray = [ "--timeout=60" ];
+  # See https://github.com/NixOS/nixpkgs/issues/381908 and https://github.com/NixOS/nixpkgs/issues/385450.
+  pytestFlagsArray = [ "--timeout=600" ];
 
   pythonImportsCheck = [ "moviepy" ];
 
