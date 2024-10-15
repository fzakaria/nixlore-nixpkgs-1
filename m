From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.rapidfuzz: support Taskflow 3.8.0
Date: Tue, 15 Oct 2024 05:01:36 +0000
Message-ID: <348681.patch.f25e1d1fb791@nixpkgs.nixlore.dev>
In-Reply-To: <348681@nixpkgs.nixlore.dev>
References: <348681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348681/commits/f25e1d1fb791e7ed1df05f5a3e1cd565b9c20d72
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rapidfuzz/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/rapidfuzz/default.nix b/pkgs/development/python-modules/rapidfuzz/default.nix
index 4e11201befd4..3a99b5ac5667 100644
--- a/pkgs/development/python-modules/rapidfuzz/default.nix
+++ b/pkgs/development/python-modules/rapidfuzz/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   pythonOlder,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   cython,
   ninja,
@@ -31,6 +32,15 @@ buildPythonPackage rec {
     hash = "sha256-hLYidU09nCSOi42zgSh7dW83glxIjFY4C6BTmy/sf60=";
   };
 
+  patches = [
+    # https://github.com/rapidfuzz/RapidFuzz/pull/414
+    (fetchpatch2 {
+      name = "support-taskflow-3.8.0.patch";
+      url = "https://github.com/rapidfuzz/RapidFuzz/commit/8f0429bbd970ccc036018b87108845c384911ff7.patch";
+      hash = "sha256-1wizdCkXYEMe5JWXUHCOCuDdS0z76FKimR47B3s2oVU=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "Cython >=3.0.11, <3.1.0" "Cython"
