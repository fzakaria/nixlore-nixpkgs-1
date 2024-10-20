From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <galkowskikasper@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] frugal-uuid: update override for new version in quicklisp
Date: Sun, 20 Oct 2024 01:20:19 +0000
Message-ID: <349892.patch.c812bc90c36d@nixpkgs.nixlore.dev>
In-Reply-To: <349892@nixpkgs.nixlore.dev>
References: <349892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349892/commits/c812bc90c36d9c6995a4d850211187248249660f
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/packages.nix | 33 +++++++++-------------
 1 file changed, 13 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index ad764f48b8ac..a56d7966453c 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -313,28 +313,21 @@ let
     ];
   };
 
-  frugal-uuid = build-asdf-system {
-    pname = "frugal-uuid";
-    version = "trunk";
-    src = pkgs.fetchFromGitHub {
-      owner = "ak-coram";
-      repo = "cl-frugal-uuid";
-      rev = "be27972333a16fc3f16bc7fbf9e3013b2123d75c";
-      hash = "sha256-rWO43vWMibF8/OxL70jle5nhd9oRWC7+MI44KWrQD48=";
-    };
-    systems = [ "frugal-uuid"
-                "frugal-uuid/non-frugal"
-                "frugal-uuid/benchmark"
-                "frugal-uuid/test" ];
-    lispLibs = with self; [
-      babel
-      bordeaux-threads
-      fiveam
+  frugal-uuid = super.frugal-uuid.overrideLispAttrs (o: {
+    systems = [
+      "frugal-uuid"
+      "frugal-uuid/non-frugal"
+      "frugal-uuid/benchmark"
+      "frugal-uuid/test"
+    ];
+    lispLibs = o.lispLibs ++ (with self; [
       ironclad
-      trivial-benchmark
+      babel
       trivial-clock
-    ];
-  };
+      trivial-benchmark
+      fiveam
+    ]);
+  });
 
   duckdb = build-asdf-system {
     pname = "duckdb";
