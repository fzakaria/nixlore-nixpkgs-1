From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.rtmixer: add cffi for cross compilation
Date: Mon, 28 Oct 2024 20:06:22 +0000
Message-ID: <351972.patch.c835e6d56e62@nixpkgs.nixlore.dev>
In-Reply-To: <351972@nixpkgs.nixlore.dev>
References: <351972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351972/commits/c835e6d56e62c3c7d304c90f2bba7c4e0b4ff6a7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes

> ModuleNotFoundError: No module named '_cffi_backend'

during the build.
---
 pkgs/development/python-modules/rtmixer/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/rtmixer/default.nix b/pkgs/development/python-modules/rtmixer/default.nix
index 5fecf2010746..a93caf9aab83 100644
--- a/pkgs/development/python-modules/rtmixer/default.nix
+++ b/pkgs/development/python-modules/rtmixer/default.nix
@@ -29,7 +29,10 @@ buildPythonPackage rec {
 
   buildInputs = [ portaudio ];
 
-  nativeBuildInputs = [ cython ];
+  nativeBuildInputs = [
+    cython
+    cffi
+  ];
 
   dependencies = [
     cffi
