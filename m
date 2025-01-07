From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] python313Packages.powerfox: 1.1.0 -> 1.2.0
Date: Tue, 07 Jan 2025 14:08:14 +0000
Message-ID: <371814.patch.2e4a79e8a3bc@nixpkgs.nixlore.dev>
In-Reply-To: <371814@nixpkgs.nixlore.dev>
References: <371814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371814/commits/2e4a79e8a3bcfec8ab915b65a7a62c671252c1ef
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/klaasnicolaas/python-powerfox/releases/tag/v1.2.0
---
 .../python-modules/powerfox/default.nix           | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/powerfox/default.nix b/pkgs/development/python-modules/powerfox/default.nix
index 0ca94792b879..17de893e5d45 100644
--- a/pkgs/development/python-modules/powerfox/default.nix
+++ b/pkgs/development/python-modules/powerfox/default.nix
@@ -4,6 +4,7 @@
   aresponses,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
   mashumaro,
   orjson,
   poetry-core,
@@ -17,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "powerfox";
-  version = "1.1.0";
+  version = "1.2.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -26,9 +27,19 @@ buildPythonPackage rec {
     owner = "klaasnicolaas";
     repo = "python-powerfox";
     tag = "v${version}";
-    hash = "sha256-stHZWGkISsemRUModIlE5CqYVVu3Mdt4ksW5tBewEDo=";
+    hash = "sha256-VSkOCJu3HXBHkvYtSe/kYFOhJ9kMrcf/ijMqvUB9aRU=";
   };
 
+  patches = [
+    # requires poetry-core>=2.0
+    (fetchpatch2 {
+      url = "https://github.com/klaasnicolaas/python-powerfox/commit/e3f1e39573fc278cd2800a2d4f4315cf0aff592b.patch";
+      includes = [ "pyproject.toml" ];
+      hash = "sha256-hkXLT3IWBVlbAwWvu/erENEsxOuIb8wv9UIVtAZqMPc=";
+      revert = true;
+    })
+  ];
+
   build-system = [ poetry-core ];
 
   dependencies = [
