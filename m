From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] coqPackages.QuickChick: remove with statements
Date: Fri, 16 Aug 2024 21:29:39 +0000
Message-ID: <335232.patch.58fe1a068fa3@nixpkgs.nixlore.dev>
In-Reply-To: <335232@nixpkgs.nixlore.dev>
References: <335232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335232/commits/58fe1a068fa363da32c51fcff904fab84ae44b95
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coq-modules/QuickChick/default.nix        | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/coq-modules/QuickChick/default.nix b/pkgs/development/coq-modules/QuickChick/default.nix
index 629e752ca628..451353a34142 100644
--- a/pkgs/development/coq-modules/QuickChick/default.nix
+++ b/pkgs/development/coq-modules/QuickChick/default.nix
@@ -5,18 +5,18 @@ let recent = lib.versions.isGe "8.7" coq.coq-version || coq.coq-version == "dev"
   pname = "QuickChick";
   owner = "QuickChick";
   inherit version;
-  defaultVersion = with lib; with versions; lib.switch [ coq.coq-version ssreflect.version ] [
-      { cases = [ (range "8.15" "8.19") pred.true  ]; out = "2.0.2"; }
-      { cases = [ (range "8.13" "8.17") pred.true  ]; out = "1.6.5"; }
-      { cases = [ "8.13" pred.true  ]; out = "1.5.0"; }
-      { cases = [ "8.12" pred.true  ]; out = "1.4.0"; }
-      { cases = [ "8.11" pred.true  ]; out = "1.3.2"; }
-      { cases = [ "8.10" pred.true  ]; out = "1.2.1"; }
-      { cases = [ "8.9"  pred.true  ];  out = "1.1.0"; }
-      { cases = [ "8.8"  pred.true  ];  out = "20190311"; }
-      { cases = [ "8.7"  isLe "1.8" ];  out = "1.0.0"; }
-      { cases = [ "8.6"  pred.true  ];  out = "20171102"; }
-      { cases = [ "8.5"  pred.true  ];  out = "20170512"; }
+  defaultVersion = lib.switch [ coq.coq-version ssreflect.version ] [
+      { cases = [ (lib.versions.range "8.15" "8.19") lib.pred.true  ]; out = "2.0.2"; }
+      { cases = [ (lib.versions.range "8.13" "8.17") lib.pred.true  ]; out = "1.6.5"; }
+      { cases = [ "8.13" lib.pred.true           ]; out = "1.5.0"; }
+      { cases = [ "8.12" lib.pred.true           ]; out = "1.4.0"; }
+      { cases = [ "8.11" lib.pred.true           ]; out = "1.3.2"; }
+      { cases = [ "8.10" lib.pred.true           ]; out = "1.2.1"; }
+      { cases = [ "8.9"  lib.pred.true           ]; out = "1.1.0"; }
+      { cases = [ "8.8"  lib.pred.true           ]; out = "20190311"; }
+      { cases = [ "8.7"  lib.versions.isLe "1.8" ]; out = "1.0.0"; }
+      { cases = [ "8.6"  lib.pred.true           ]; out = "20171102"; }
+      { cases = [ "8.5"  lib.pred.true           ]; out = "20170512"; }
     ] null;
   release."2.0.2".sha256    = "sha256-xxKkwDRjB8nUiXNhein1Ppn0DP5FZ13J90xUPAnQBbs=";
   release."2.0.1".sha256    = "sha256-gJc+9Or6tbqE00920Il4pnEvokRoiADX6CxP/Q0QZaY=";
