From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] restic-rest-server: move to pkgs/by-name
Date: Sun, 01 Jun 2025 02:16:21 +0000
Message-ID: <412807.patch.89fc6086ea1d@nixpkgs.nixlore.dev>
In-Reply-To: <412807@nixpkgs.nixlore.dev>
References: <412807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412807/commits/89fc6086ea1ddee1c4fcc6591368e1e0eff74f3b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/re/restic-rest-server/package.nix | 31 +++++++++++++++++++
 pkgs/tools/backup/restic/rest-server.nix      | 31 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 31 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/by-name/re/restic-rest-server/package.nix
 delete mode 100644 pkgs/tools/backup/restic/rest-server.nix

diff --git a/pkgs/by-name/re/restic-rest-server/package.nix b/pkgs/by-name/re/restic-rest-server/package.nix
new file mode 100644
index 000000000000..980a8241681f
--- /dev/null
+++ b/pkgs/by-name/re/restic-rest-server/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+}:
+
+buildGoModule rec {
+  pname = "restic-rest-server";
+  version = "0.14.0";
+
+  src = fetchFromGitHub {
+    owner = "restic";
+    repo = "rest-server";
+    rev = "v${version}";
+    hash = "sha256-cWnZ91mrllhTlCLb+BoJMXqUON2wOWCqVShg+NKU7gs=";
+  };
+
+  vendorHash = "sha256-Fg8dDqehART535LYEOLazQntUAKxv9nmBN1RByW4OYE=";
+
+  passthru.tests.restic = nixosTests.restic-rest-server;
+
+  meta = with lib; {
+    changelog = "https://github.com/restic/rest-server/blob/${src.rev}/CHANGELOG.md";
+    description = "High performance HTTP server that implements restic's REST backend API";
+    mainProgram = "rest-server";
+    homepage = "https://github.com/restic/rest-server";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/tools/backup/restic/rest-server.nix b/pkgs/tools/backup/restic/rest-server.nix
deleted file mode 100644
index 980a8241681f..000000000000
--- a/pkgs/tools/backup/restic/rest-server.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nixosTests,
-}:
-
-buildGoModule rec {
-  pname = "restic-rest-server";
-  version = "0.14.0";
-
-  src = fetchFromGitHub {
-    owner = "restic";
-    repo = "rest-server";
-    rev = "v${version}";
-    hash = "sha256-cWnZ91mrllhTlCLb+BoJMXqUON2wOWCqVShg+NKU7gs=";
-  };
-
-  vendorHash = "sha256-Fg8dDqehART535LYEOLazQntUAKxv9nmBN1RByW4OYE=";
-
-  passthru.tests.restic = nixosTests.restic-rest-server;
-
-  meta = with lib; {
-    changelog = "https://github.com/restic/rest-server/blob/${src.rev}/CHANGELOG.md";
-    description = "High performance HTTP server that implements restic's REST backend API";
-    mainProgram = "rest-server";
-    homepage = "https://github.com/restic/rest-server";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9b4db4c33be0..ad78a925f9a5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10889,8 +10889,6 @@ with pkgs;
 
   restic = callPackage ../tools/backup/restic { };
 
-  restic-rest-server = callPackage ../tools/backup/restic/rest-server.nix { };
-
   rethinkdb = callPackage ../servers/nosql/rethinkdb {
     stdenv = clangStdenv;
     libtool = cctools;
