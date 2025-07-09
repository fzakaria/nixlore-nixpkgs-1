From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.*: more 9.0 -> 9.1
Date: Wed, 09 Jul 2025 11:24:44 +0000
Message-ID: <423752.patch.9bd6ca2a83a1@nixpkgs.nixlore.dev>
In-Reply-To: <423752@nixpkgs.nixlore.dev>
References: <423752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423752/commits/9bd6ca2a83a1c5946575155040224910543722cd
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coq-modules/ElmExtraction/default.nix     |  2 +-
 .../coq-modules/RustExtraction/default.nix    | 25 ++++++++-----------
 .../coq-modules/coq-record-update/default.nix |  2 +-
 .../coq-modules/coquelicot/default.nix        |  2 +-
 .../coq-modules/fcsl-pcm/default.nix          |  2 +-
 .../development/coq-modules/flocq/default.nix |  2 +-
 .../coq-modules/jasmin/default.nix            |  2 +-
 .../vscoq-language-server/default.nix         | 23 ++++++-----------
 8 files changed, 24 insertions(+), 36 deletions(-)

diff --git a/pkgs/development/coq-modules/ElmExtraction/default.nix b/pkgs/development/coq-modules/ElmExtraction/default.nix
index 5213e23bfc60..c90c128ba5d2 100644
--- a/pkgs/development/coq-modules/ElmExtraction/default.nix
+++ b/pkgs/development/coq-modules/ElmExtraction/default.nix
@@ -32,7 +32,7 @@ mkCoqDerivation {
         metacoq.version
       ]
       [
-        (case (range "8.17" "9.1") (range "1.3.1" "1.3.4") "0.1.1")
+        (case (range "8.17" "9.0") (range "1.3.1" "1.3.4") "0.1.1")
       ]
       null;
 
diff --git a/pkgs/development/coq-modules/RustExtraction/default.nix b/pkgs/development/coq-modules/RustExtraction/default.nix
index 6f2171bf0875..7cddfbf14b0e 100644
--- a/pkgs/development/coq-modules/RustExtraction/default.nix
+++ b/pkgs/development/coq-modules/RustExtraction/default.nix
@@ -16,6 +16,15 @@ mkCoqDerivation {
 
   inherit version;
   defaultVersion =
+    let
+      case = coq: mc: out: {
+        cases = [
+          coq
+          mc
+        ];
+        inherit out;
+      };
+    in
     with versions;
     switch
       [
@@ -23,20 +32,8 @@ mkCoqDerivation {
         metacoq.version
       ]
       [
-        {
-          cases = [
-            (range "8.17" "8.19")
-            (range "1.3.1" "1.3.3")
-          ];
-          out = "0.1.0";
-        }
-        {
-          cases = [
-            (range "8.20" "9.0")
-            (range "1.3.2" "1.3.4")
-          ];
-          out = "0.1.1";
-        }
+        (case (range "8.20" "9.0") (range "1.3.2" "1.3.4") "0.1.1")
+        (case (range "8.17" "8.19") (range "1.3.1" "1.3.3") "0.1.0")
       ]
       null;
 
diff --git a/pkgs/development/coq-modules/coq-record-update/default.nix b/pkgs/development/coq-modules/coq-record-update/default.nix
index c1e125b509ac..e8bfcc2bfff1 100644
--- a/pkgs/development/coq-modules/coq-record-update/default.nix
+++ b/pkgs/development/coq-modules/coq-record-update/default.nix
@@ -15,7 +15,7 @@ mkCoqDerivation {
     in
     with lib.versions;
     lib.switch coq.coq-version [
-      (case (range "8.10" "9.0") "0.3.4")
+      (case (range "8.10" "9.1") "0.3.4")
     ] null;
   release."0.3.4".sha256 = "sha256-AhEcugUiVIsgbq884Lur/bQIuGw8prk+3AlNkP1omcw=";
   release."0.3.3".sha256 = "sha256-HDIPeFHiC9EwhiOH7yMGJ9d2zJMhboTpRGf9kWcB9Io=";
diff --git a/pkgs/development/coq-modules/coquelicot/default.nix b/pkgs/development/coq-modules/coquelicot/default.nix
index b9f3ff50a27c..ac3fd2e054f6 100644
--- a/pkgs/development/coq-modules/coquelicot/default.nix
+++ b/pkgs/development/coq-modules/coquelicot/default.nix
@@ -19,7 +19,7 @@ mkCoqDerivation {
     in
     with lib.versions;
     lib.switch coq.coq-version [
-      (case (range "8.12" "9.0") "3.4.3")
+      (case (range "8.12" "9.1") "3.4.3")
       (case (range "8.12" "8.20") "3.4.2")
       (case (range "8.12" "8.18") "3.4.0")
       (case (range "8.12" "8.17") "3.3.0")
diff --git a/pkgs/development/coq-modules/fcsl-pcm/default.nix b/pkgs/development/coq-modules/fcsl-pcm/default.nix
index 98c743ad06cc..8b32371446d3 100644
--- a/pkgs/development/coq-modules/fcsl-pcm/default.nix
+++ b/pkgs/development/coq-modules/fcsl-pcm/default.nix
@@ -26,7 +26,7 @@ mkCoqDerivation {
     lib.switch
       [ coq.coq-version mathcomp-algebra.version ]
       [
-        (case (range "9.0" "9.0") (range "2.4.0" "2.4.0") "2.2.0")
+        (case (range "9.0" "9.1") (range "2.4.0" "2.4.0") "2.2.0")
       ]
       null;
   release."2.2.0".sha256 = "sha256-VnfK+RHWiq27hxEJ9stpVp609/dMiPH6UHFhzaHdAnM=";
diff --git a/pkgs/development/coq-modules/flocq/default.nix b/pkgs/development/coq-modules/flocq/default.nix
index 1d7871089fa9..c7b44e391926 100644
--- a/pkgs/development/coq-modules/flocq/default.nix
+++ b/pkgs/development/coq-modules/flocq/default.nix
@@ -19,7 +19,7 @@ mkCoqDerivation {
     in
     with lib.versions;
     lib.switch coq.coq-version [
-      (case (range "8.15" "9.0") "4.2.1")
+      (case (range "8.15" "9.1") "4.2.1")
       (case (range "8.14" "8.20") "4.2.0")
       (case (range "8.14" "8.18") "4.1.3")
       (case (range "8.14" "8.17") "4.1.1")
diff --git a/pkgs/development/coq-modules/jasmin/default.nix b/pkgs/development/coq-modules/jasmin/default.nix
index d7545d9bba62..1743ff667328 100644
--- a/pkgs/development/coq-modules/jasmin/default.nix
+++ b/pkgs/development/coq-modules/jasmin/default.nix
@@ -27,7 +27,7 @@ mkCoqDerivation {
     lib.switch
       [ coq.coq-version mathcomp.version ]
       [
-        (case (range "8.19" "9.0") (range "2.2" "2.4") "2025.02.0")
+        (case (range "8.19" "9.1") (range "2.2" "2.4") "2025.02.0")
         (case (isEq "8.18") (isEq "2.2") "2024.07.2")
       ]
       null;
diff --git a/pkgs/development/coq-modules/vscoq-language-server/default.nix b/pkgs/development/coq-modules/vscoq-language-server/default.nix
index f4fd8e2ecb29..a17ecfe91d36 100644
--- a/pkgs/development/coq-modules/vscoq-language-server/default.nix
+++ b/pkgs/development/coq-modules/vscoq-language-server/default.nix
@@ -11,24 +11,15 @@
 let
   ocamlPackages = coq.ocamlPackages;
   defaultVersion =
+    let
+      case = case: out: { inherit case out; };
+    in
     with lib.versions;
     lib.switch coq.coq-version [
-      {
-        case = range "8.18" "9.0";
-        out = "2.2.6";
-      }
-      {
-        case = range "8.18" "8.20";
-        out = "2.2.1";
-      }
-      {
-        case = range "8.18" "8.19";
-        out = "2.1.2";
-      }
-      {
-        case = isEq "8.18";
-        out = "2.0.3+coq8.18";
-      }
+      (case (range "8.18" "9.1") "2.2.6")
+      (case (range "8.18" "8.20") "2.2.1")
+      (case (range "8.18" "8.19") "2.1.2")
+      (case (isEq "8.18") "2.0.3+coq8.18")
     ] null;
   location = {
     domain = "github.com";
