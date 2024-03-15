From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docopts: use buildGoModule
Date: Fri, 15 Mar 2024 08:48:35 +0000
Message-ID: <296106.patch.775b85b0210d@nixpkgs.nixlore.dev>
In-Reply-To: <296106@nixpkgs.nixlore.dev>
References: <296106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296106/commits/775b85b0210d7d4c0c28c1267a183dcd5a1d80b5
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/docopts/default.nix            | 21 ++++++++++++-------
 pkgs/development/tools/misc/docopts/deps.nix  | 11 ----------
 pkgs/development/tools/misc/docopts/go.mod    |  5 +++++
 pkgs/development/tools/misc/docopts/go.sum    |  2 ++
 4 files changed, 20 insertions(+), 19 deletions(-)
 delete mode 100644 pkgs/development/tools/misc/docopts/deps.nix
 create mode 100644 pkgs/development/tools/misc/docopts/go.mod
 create mode 100644 pkgs/development/tools/misc/docopts/go.sum

diff --git a/pkgs/development/tools/misc/docopts/default.nix b/pkgs/development/tools/misc/docopts/default.nix
index 1b7834318772..e4fa3ed05b12 100644
--- a/pkgs/development/tools/misc/docopts/default.nix
+++ b/pkgs/development/tools/misc/docopts/default.nix
@@ -1,6 +1,6 @@
-{ lib, buildGoPackage, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "docopts";
   version = "0.6.4-with-no-mangle-double-dash";
 
@@ -8,21 +8,26 @@ buildGoPackage rec {
     owner = "docopt";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0zxax0kl8wqpkzmw9ij4qgfhjbk4r7996pjyp9xf5icyk8knp00q";
+    hash = "sha256-GIBrJ5qexeJ6ul5ek9LJZC4J3cNExsTrnxdzRCfoqn8=";
   };
 
-  goPackagePath = "github.com/docopt/${pname}";
+  vendorHash = "sha256-+pMgaHB69itbQ+BDM7/oaJg3HrT1UN+joJL7BO/2vxE=";
 
-  goDeps = ./deps.nix;
+  preBuild = ''
+    cp ${./go.mod} go.mod
+    cp ${./go.sum} go.sum
+  '';
+
+  subPackages = [ "." ];
 
-  subPackages = [ "./" ];
+  ldflags = [ "-s" "-w" ];
 
   postInstall = ''
-    install -D -m 755 ./go/src/$goPackagePath/docopts.sh $out/bin/docopts.sh
+    install -D -m 755 ./docopts.sh $out/bin/docopts.sh
   '';
 
   meta = with lib; {
-    homepage = "https://github.com/docopt/${pname}";
+    homepage = "https://github.com/docopt/docopts";
     description = "docopt CLI tool for shell scripting";
     license = licenses.mit;
     maintainers = [ maintainers.confus ];
diff --git a/pkgs/development/tools/misc/docopts/deps.nix b/pkgs/development/tools/misc/docopts/deps.nix
deleted file mode 100644
index 8cc1686de7d6..000000000000
--- a/pkgs/development/tools/misc/docopts/deps.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-[
-  {
-    goPackagePath = "github.com/docopt/docopt-go";
-    fetch = {
-      type = "git";
-      url = "https://github.com/docopt/docopt.go";
-      rev = "ee0de3bc6815ee19d4a46c7eb90f829db0e014b1"; # "0.6.2";
-      sha256 = "sha256-0mCKIC5x7aauBL8ahXB9ExMfoTJl55HaafWWWPNRmUI=";
-    };
-  }
-]
diff --git a/pkgs/development/tools/misc/docopts/go.mod b/pkgs/development/tools/misc/docopts/go.mod
new file mode 100644
index 000000000000..5d5f8ffbf2d5
--- /dev/null
+++ b/pkgs/development/tools/misc/docopts/go.mod
@@ -0,0 +1,5 @@
+module github.com/docopt/docopts
+
+go 1.21
+
+require github.com/docopt/docopt-go v0.0.0-20180111231733-ee0de3bc6815
diff --git a/pkgs/development/tools/misc/docopts/go.sum b/pkgs/development/tools/misc/docopts/go.sum
new file mode 100644
index 000000000000..42c4f03ee7f0
--- /dev/null
+++ b/pkgs/development/tools/misc/docopts/go.sum
@@ -0,0 +1,2 @@
+github.com/docopt/docopt-go v0.0.0-20180111231733-ee0de3bc6815 h1:bWDMxwH3px2JBh6AyO7hdCn/PkvCZXii8TGj7sbtEbQ=
+github.com/docopt/docopt-go v0.0.0-20180111231733-ee0de3bc6815/go.mod h1:WwZ+bS3ebgob9U8Nd0kOddGdZWjyMGR8Wziv+TBNwSE=
