From: "Thomas Heijligen" <src@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.e3-core: Add autoPatchelfHook
Date: Tue, 20 Feb 2024 19:05:23 +0000
Message-ID: <290238.patch.1ba19c24cd42@nixpkgs.nixlore.dev>
In-Reply-To: <290238@nixpkgs.nixlore.dev>
References: <290238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290238/commits/1ba19c24cd42fd1ec731f8562003d71cda91d83e
X-GitHub-Login: heijligen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

e3-core ships with rlimit binaries in src/e3/os/data.
Use autoPatchelfHook to make them usable.
---
 pkgs/development/python-modules/e3-core/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/e3-core/default.nix b/pkgs/development/python-modules/e3-core/default.nix
index 0fea7959c9f3..3139675d9c1d 100644
--- a/pkgs/development/python-modules/e3-core/default.nix
+++ b/pkgs/development/python-modules/e3-core/default.nix
@@ -1,4 +1,5 @@
-{ buildPythonPackage
+{ autoPatchelfHook
+, buildPythonPackage
 , colorama
 , coverage
 , distro
@@ -39,6 +40,7 @@ buildPythonPackage rec {
   ];
 
   nativeBuildInputs = [
+    autoPatchelfHook
     setuptools
   ];
 
