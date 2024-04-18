From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python311Packages.langsmith: attr is linux-only
Date: Thu, 18 Apr 2024 07:19:15 +0000
Message-ID: <304999.patch.28bf5e76ddd2@nixpkgs.nixlore.dev>
In-Reply-To: <304999@nixpkgs.nixlore.dev>
References: <304999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304999/commits/28bf5e76ddd20dd7f0fd6de84dcdd40a7bb7e631
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langsmith/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/langsmith/default.nix b/pkgs/development/python-modules/langsmith/default.nix
index db00f39cfe89..35e9d068c11c 100644
--- a/pkgs/development/python-modules/langsmith/default.nix
+++ b/pkgs/development/python-modules/langsmith/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   attr,
   buildPythonPackage,
   fetchFromGitHub,
@@ -44,10 +45,11 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    attr
     freezegun
     pytest-asyncio
     pytestCheckHook
+  ] ++ lib.optionals stdenv.isLinux [
+    attr
   ];
 
   disabledTests = [
