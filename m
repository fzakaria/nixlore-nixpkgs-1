From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-render-docs: move pytestCheckHook to nativeCheckInputs
Date: Tue, 11 Feb 2025 14:36:40 +0000
Message-ID: <381177.patch.be6f48bc3942@nixpkgs.nixlore.dev>
In-Reply-To: <381177@nixpkgs.nixlore.dev>
References: <381177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381177/commits/be6f48bc3942ec2a2a26778365f6b4ca7ad696d4
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, it was in nativeBuildInputs which caused tests to run while
cross compiling. This attempts to run host python on the build machine.
---
 pkgs/by-name/ni/nixos-render-docs/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-render-docs/package.nix b/pkgs/by-name/ni/nixos-render-docs/package.nix
index 9e58c3561c16..2b417bf86383 100644
--- a/pkgs/by-name/ni/nixos-render-docs/package.nix
+++ b/pkgs/by-name/ni/nixos-render-docs/package.nix
@@ -38,9 +38,12 @@ python.pkgs.buildPythonApplication rec {
     src = ./src;
   };
 
-  nativeBuildInputs = with python.pkgs; [
-    setuptools
-    pytestCheckHook
+  nativeCheckInputs = [
+    python.pkgs.pytestCheckHook
+  ];
+
+  build-system = [
+    python.pkgs.setuptools
   ];
 
   propagatedBuildInputs = with python.pkgs; [
