From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python312Packages.txtorcon: fix tests
Date: Fri, 16 Aug 2024 13:04:24 +0000
Message-ID: <335112.patch.720fee1bd5f8@nixpkgs.nixlore.dev>
In-Reply-To: <335112@nixpkgs.nixlore.dev>
References: <335112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335112/commits/720fee1bd5f84b087c6745734a1b8d79d31f8f92
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/txtorcon/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/txtorcon/default.nix b/pkgs/development/python-modules/txtorcon/default.nix
index 7bdb9a915820..6c6f7c86b3a0 100644
--- a/pkgs/development/python-modules/txtorcon/default.nix
+++ b/pkgs/development/python-modules/txtorcon/default.nix
@@ -4,6 +4,7 @@
   automat,
   buildPythonPackage,
   cryptography,
+  fetchpatch2,
   fetchPypi,
   geoip,
   incremental,
@@ -27,6 +28,15 @@ buildPythonPackage rec {
     hash = "sha256-cfha6T121yZRAFnJ7XTmCLxaXJ99EDhTtJ5BQoBAai8=";
   };
 
+  patches = [
+    # https://github.com/meejah/txtorcon/pull/400
+    (fetchpatch2 {
+      name = "twisted-24.7.0-fixes.patch";
+      url = "https://github.com/meejah/txtorcon/commit/88b5dc2971514babd36d837c93550715dea44b09.patch";
+      hash = "sha256-O7kFZw+y1PHJRcMdxCczy8UZd3ruLhjLMxh2tcawWI4=";
+    })
+  ];
+
   propagatedBuildInputs = [
     cryptography
     incremental
