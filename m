From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <galkowskikasper@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] cl-duckdb: update override for version in quicklisp
Date: Sun, 20 Oct 2024 01:20:20 +0000
Message-ID: <349892.patch.2c1f56b9615c@nixpkgs.nixlore.dev>
In-Reply-To: <349892@nixpkgs.nixlore.dev>
References: <349892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349892/commits/2c1f56b9615c3b90e4ee24d0437e8c30ab5485f5
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/packages.nix | 28 ++--------------------
 pkgs/development/lisp-modules/ql.nix       |  3 +++
 2 files changed, 5 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index a56d7966453c..f8bbf43ded3a 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -329,33 +329,9 @@ let
     ]);
   });
 
-  duckdb = build-asdf-system {
-    pname = "duckdb";
-    version = "trunk";
-    src = pkgs.fetchFromGitHub {
-      owner = "ak-coram";
-      repo = "cl-duckdb";
-      rev = "3ed1df5ba5c738a0b7fed7aa73632ec86f558d09";
-      hash = "sha256-AJMxhtDACe6WTwEOxLsC8y6uBaPqjt8HLRw/eIZI02E=";
-    };
+  duckdb = super.duckdb.overrideLispAttrs (o: {
     systems = [ "duckdb" "duckdb/test" "duckdb/benchmark" ];
-    lispLibs = with self; [
-      bordeaux-threads
-      cffi-libffi
-      cl-ascii-table
-      cl-spark
-      cl-ppcre
-      frugal-uuid
-      let-plus
-      local-time
-      local-time-duration
-      periods
-      float-features
-    ];
-    nativeLibs = with pkgs; [
-      duckdb libffi
-    ];
-  };
+  });
 
   polyclot = build-asdf-system {
     pname = "polyclot";
diff --git a/pkgs/development/lisp-modules/ql.nix b/pkgs/development/lisp-modules/ql.nix
index 9ce7655903a7..88e3b3b4d274 100644
--- a/pkgs/development/lisp-modules/ql.nix
+++ b/pkgs/development/lisp-modules/ql.nix
@@ -98,6 +98,9 @@ let
     sqlite = super.sqlite.overrideLispAttrs (o: {
       nativeLibs = [ pkgs.sqlite ];
     });
+    duckdb = super.duckdb.overrideLispAttrs (o: {
+      nativeLibs = [ pkgs.duckdb ];
+    });
     cl-libuv = super.cl-libuv.overrideLispAttrs (o: {
       nativeBuildInputs = [ pkgs.libuv ];
       nativeLibs = [ pkgs.libuv ];
