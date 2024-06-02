From: "Alex" <12470950+alex-nt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] gaphor: 2.8.2 -> 2.26.0 Add smoke test and maintainer
Date: Sun, 02 Jun 2024 14:59:49 +0000
Message-ID: <316688.patch.3eb1450d8b2c@nixpkgs.nixlore.dev>
In-Reply-To: <316688@nixpkgs.nixlore.dev>
References: <316688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316688/commits/3eb1450d8b2c1dbe6a6e5b080b0aca2b9a7534a9
X-GitHub-Login: alex-nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                             | 6 ++++++
 .../python-modules/better-exceptions/default.nix            | 3 +++
 2 files changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a02b6f0be78f..79bcec755c3b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -949,6 +949,12 @@
     github = "Alexnortung";
     githubId = 1552267;
   };
+  alex-nt = {
+    email = "nix@azuremyst.org";
+    github = "alex-nt";
+    githubId = 12470950;
+    name = "AN";
+  };
   alexoundos = {
     email = "alexoundos@gmail.com";
     github = "AleXoundOS";
diff --git a/pkgs/development/python-modules/better-exceptions/default.nix b/pkgs/development/python-modules/better-exceptions/default.nix
index 98185b0810e3..a522ccc7ac70 100644
--- a/pkgs/development/python-modules/better-exceptions/default.nix
+++ b/pkgs/development/python-modules/better-exceptions/default.nix
@@ -18,6 +18,8 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  pythonImportsCheck = [ "better-exceptions" ]
+
   # As noted by @WolfangAukang, some check files need to be disabled because of various errors, same with some tests.
   # After disabling and running the build, no tests are collected.
   doCheck = false;
@@ -26,5 +28,6 @@ buildPythonPackage rec {
     description = "Pretty and more helpful exceptions in Python, automatically.";
     homepage = "https://github.com/qix-/better-exceptions";
     license = lib.licenses.mit;
+    maintainers = lib.maintainers.alex-nt;
   };
 }
