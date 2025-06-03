From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] treewide: set meta.mainProgram for buildGraalvmNativeImage users
Date: Tue, 03 Jun 2025 17:24:03 +0000
Message-ID: <413663.patch.de57db2293d1@nixpkgs.nixlore.dev>
In-Reply-To: <413663@nixpkgs.nixlore.dev>
References: <413663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413663/commits/de57db2293d1a0d474dd141e095f8675cbf08e15
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clj-kondo/package.nix    | 1 +
 pkgs/by-name/cl/clojure-lsp/package.nix  | 1 +
 pkgs/by-name/je/jet/package.nix          | 1 +
 pkgs/by-name/sc/scala-update/package.nix | 1 +
 4 files changed, 4 insertions(+)

diff --git a/pkgs/by-name/cl/clj-kondo/package.nix b/pkgs/by-name/cl/clj-kondo/package.nix
index f2d772b9fd66..1649ccada122 100644
--- a/pkgs/by-name/cl/clj-kondo/package.nix
+++ b/pkgs/by-name/cl/clj-kondo/package.nix
@@ -31,5 +31,6 @@ buildGraalvmNativeImage rec {
       jlesquembre
       bandresen
     ];
+    mainProgram = "clj-kondo";
   };
 }
diff --git a/pkgs/by-name/cl/clojure-lsp/package.nix b/pkgs/by-name/cl/clojure-lsp/package.nix
index 695ada8c5491..f8e266560628 100644
--- a/pkgs/by-name/cl/clojure-lsp/package.nix
+++ b/pkgs/by-name/cl/clojure-lsp/package.nix
@@ -80,5 +80,6 @@ buildGraalvmNativeImage rec {
     sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.ericdallo ];
+    mainProgram = "clojure-lsp";
   };
 }
diff --git a/pkgs/by-name/je/jet/package.nix b/pkgs/by-name/je/jet/package.nix
index de4c48c353ae..6358674e40a4 100644
--- a/pkgs/by-name/je/jet/package.nix
+++ b/pkgs/by-name/je/jet/package.nix
@@ -34,5 +34,6 @@ buildGraalvmNativeImage rec {
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.epl10;
     maintainers = with maintainers; [ ericdallo ];
+    mainProgram = "jet";
   };
 }
diff --git a/pkgs/by-name/sc/scala-update/package.nix b/pkgs/by-name/sc/scala-update/package.nix
index 451447617cb7..849dcc6c327d 100644
--- a/pkgs/by-name/sc/scala-update/package.nix
+++ b/pkgs/by-name/sc/scala-update/package.nix
@@ -52,5 +52,6 @@ buildGraalvmNativeImage {
     homepage = "https://github.com/kitlangton/scala-update";
     license = licenses.asl20;
     maintainers = [ maintainers.rtimush ];
+    mainProgram = "scala-update";
   };
 }
