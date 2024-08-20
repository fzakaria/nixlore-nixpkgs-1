From: "Daylin Morgan" <me@dayl.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nimlangserver: 1.2.0 -> 1.4.0
Date: Tue, 20 Aug 2024 21:28:46 +0000
Message-ID: <336168.patch.4fde325bdb18@nixpkgs.nixlore.dev>
In-Reply-To: <336168@nixpkgs.nixlore.dev>
References: <336168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336168/commits/4fde325bdb1820f69028117574991d5be604dda2
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nimlangserver/package.nix | 46 ++++++++++++-----------
 1 file changed, 24 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/ni/nimlangserver/package.nix b/pkgs/by-name/ni/nimlangserver/package.nix
index 2a5f7d36e14d..bd8e00d25bc9 100644
--- a/pkgs/by-name/ni/nimlangserver/package.nix
+++ b/pkgs/by-name/ni/nimlangserver/package.nix
@@ -3,29 +3,31 @@
   buildNimPackage,
   fetchFromGitHub,
 }:
-buildNimPackage (final: prev: {
-  pname = "nimlangserver";
-  version = "1.2.0";
+buildNimPackage (
+  final: prev: rec {
+    pname = "nimlangserver";
+    version = "1.4.0";
 
-  # lock.json generated with github.com/daylinmorgan/nnl
-  lockFile = ./lock.json;
+    # lock.json generated with github.com/daylinmorgan/nnl
+    lockFile = ./lock.json;
 
-  src = fetchFromGitHub {
-    owner = "nim-lang";
-    repo = "langserver";
-    rev = "71b59bfa77dabf6b8b381f6e18a1d963a1a658fc";
-    hash = "sha256-dznegEhRHvztrNhBcUhW83RYgJpduwdGLWj/tJ//K8c=";
-  };
+    src = fetchFromGitHub {
+      owner = "nim-lang";
+      repo = "langserver";
+      rev = "v${version}";
+      hash = "sha256-mh+p8t8/mbZvgsJ930lXkcBdUjjioZoNyNZzwywAiUI=";
+    };
 
-  doCheck = false;
+    doCheck = false;
 
-  meta = with lib;
-    final.src.meta
-    // {
-      description = "Nim language server implementation (based on nimsuggest)";
-      homepage = "https://github.com/nim-lang/langserver";
-      license = licenses.mit;
-      mainProgram = "nimlangserver";
-      maintainers = with maintainers; [daylinmorgan];
-    };
-})
+    meta =
+      final.src.meta
+      // (with lib; {
+        description = "Nim language server implementation (based on nimsuggest)";
+        homepage = "https://github.com/nim-lang/langserver";
+        license = licenses.mit;
+        mainProgram = "nimlangserver";
+        maintainers = with maintainers; [ daylinmorgan ];
+      });
+  }
+)
