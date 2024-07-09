From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] thefuck: pin to python 3.11 to fix build
Date: Tue, 09 Jul 2024 15:11:43 +0000
Message-ID: <325875.patch.69e5cb5b48e8@nixpkgs.nixlore.dev>
In-Reply-To: <325875@nixpkgs.nixlore.dev>
References: <325875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325875/commits/69e5cb5b48e858a06434d70defdc18dd74591dcc
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thefuck/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/th/thefuck/package.nix b/pkgs/by-name/th/thefuck/package.nix
index c38d91552f85..df075eca6deb 100644
--- a/pkgs/by-name/th/thefuck/package.nix
+++ b/pkgs/by-name/th/thefuck/package.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchFromGitHub, python3Packages, go }:
+{ lib, stdenv, fetchFromGitHub, python311Packages, go }:
 
-python3Packages.buildPythonApplication rec {
+python311Packages.buildPythonApplication rec {
   pname = "thefuck";
   version = "3.32";
 
@@ -11,9 +11,9 @@ python3Packages.buildPythonApplication rec {
     sha256 = "sha256-bRCy95owBJaxoyCNQF6gEENoxCkmorhyKzZgU1dQN6I=";
   };
 
-  propagatedBuildInputs = with python3Packages; [ colorama decorator psutil pyte six ];
+  propagatedBuildInputs = with python311Packages; [ colorama decorator psutil pyte six ];
 
-  nativeCheckInputs = [ go ] ++ (with python3Packages; [ mock pytest7CheckHook pytest-mock ]);
+  nativeCheckInputs = [ go ] ++ (with python311Packages; [ mock pytest7CheckHook pytest-mock ]);
 
   disabledTests = lib.optionals stdenv.isDarwin [
     "test_settings_defaults"
