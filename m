From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] eslint_d: Move to pkgs/by-name/ folder
Date: Sat, 12 Oct 2024 13:55:10 +0000
Message-ID: <348097.patch.6b6ffbd802e4@nixpkgs.nixlore.dev>
In-Reply-To: <348097@nixpkgs.nixlore.dev>
References: <348097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348097/commits/6b6ffbd802e4086a9555259a456e6f0da1f8a88f
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/eslint_d/package.nix        | 27 +++++++++++++++++++++
 pkgs/development/tools/eslint_d/default.nix | 27 ---------------------
 pkgs/top-level/all-packages.nix             |  2 --
 3 files changed, 27 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/by-name/es/eslint_d/package.nix
 delete mode 100644 pkgs/development/tools/eslint_d/default.nix

diff --git a/pkgs/by-name/es/eslint_d/package.nix b/pkgs/by-name/es/eslint_d/package.nix
new file mode 100644
index 000000000000..6e6607372db9
--- /dev/null
+++ b/pkgs/by-name/es/eslint_d/package.nix
@@ -0,0 +1,27 @@
+{ lib, buildNpmPackage, fetchFromGitHub, eslint_d, testers }:
+
+buildNpmPackage rec {
+  pname = "eslint_d";
+  version = "14.1.1";
+
+  src = fetchFromGitHub {
+    owner = "mantoni";
+    repo = "eslint_d.js";
+    rev = "v${version}";
+    hash = "sha256-r+AQFFzB3PhvER6oVHpqQiFuaHuT+2O8gL2zu8aCTbs=";
+  };
+
+  npmDepsHash = "sha256-XOFRzGPrisXE8GyqVO5xms+o9OwA9w0y+uJkcdyX+z0=";
+
+  dontNpmBuild = true;
+
+  passthru.tests.version = testers.testVersion { package = eslint_d; version = src.rev; };
+
+  meta = with lib; {
+    description = "Makes eslint the fastest linter on the planet";
+    homepage = "https://github.com/mantoni/eslint_d.js";
+    license = licenses.mit;
+    maintainers = [ maintainers.ehllie ];
+    mainProgram = "eslint_d";
+  };
+}
diff --git a/pkgs/development/tools/eslint_d/default.nix b/pkgs/development/tools/eslint_d/default.nix
deleted file mode 100644
index 6e6607372db9..000000000000
--- a/pkgs/development/tools/eslint_d/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ lib, buildNpmPackage, fetchFromGitHub, eslint_d, testers }:
-
-buildNpmPackage rec {
-  pname = "eslint_d";
-  version = "14.1.1";
-
-  src = fetchFromGitHub {
-    owner = "mantoni";
-    repo = "eslint_d.js";
-    rev = "v${version}";
-    hash = "sha256-r+AQFFzB3PhvER6oVHpqQiFuaHuT+2O8gL2zu8aCTbs=";
-  };
-
-  npmDepsHash = "sha256-XOFRzGPrisXE8GyqVO5xms+o9OwA9w0y+uJkcdyX+z0=";
-
-  dontNpmBuild = true;
-
-  passthru.tests.version = testers.testVersion { package = eslint_d; version = src.rev; };
-
-  meta = with lib; {
-    description = "Makes eslint the fastest linter on the planet";
-    homepage = "https://github.com/mantoni/eslint_d.js";
-    license = licenses.mit;
-    maintainers = [ maintainers.ehllie ];
-    mainProgram = "eslint_d";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2d21ffc081ef..74f0815f04ed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -745,8 +745,6 @@ with pkgs;
 
   erosmb = callPackage ../tools/security/erosmb { };
 
-  eslint_d = callPackage ../development/tools/eslint_d { };
-
   oauth2c = callPackage ../tools/security/oauth2c { };
 
   octodns = python3Packages.callPackage ../tools/networking/octodns { };
