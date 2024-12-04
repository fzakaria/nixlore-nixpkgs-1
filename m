From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] termshot: 0.2.8 -> 0.2.12
Date: Wed, 04 Dec 2024 19:35:56 +0000
Message-ID: <361852.patch.4198bea39e4e@nixpkgs.nixlore.dev>
In-Reply-To: <361852@nixpkgs.nixlore.dev>
References: <361852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361852/commits/4198bea39e4e60c0bcab4ef594dab779cfbdb8b9
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termshot/go-mod.patch | 12 ++++++++++++
 pkgs/by-name/te/termshot/package.nix  |  8 +++++---
 2 files changed, 17 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/te/termshot/go-mod.patch

diff --git a/pkgs/by-name/te/termshot/go-mod.patch b/pkgs/by-name/te/termshot/go-mod.patch
new file mode 100644
index 000000000000..5618ec24f8b2
--- /dev/null
+++ b/pkgs/by-name/te/termshot/go-mod.patch
@@ -0,0 +1,12 @@
+diff --git a/go.mod b/go.mod
+index 6627fb1..a3397a9 100644
+--- a/go.mod
++++ b/go.mod
+@@ -1,6 +1,6 @@
+ module github.com/homeport/termshot
+ 
+-go 1.20
++go 1.22.0
+ 
+ require (
+ 	github.com/creack/pty v1.1.23
diff --git a/pkgs/by-name/te/termshot/package.nix b/pkgs/by-name/te/termshot/package.nix
index 17f83504ef46..7ef65ba90e30 100644
--- a/pkgs/by-name/te/termshot/package.nix
+++ b/pkgs/by-name/te/termshot/package.nix
@@ -5,16 +5,18 @@
 }:
 buildGoModule rec {
   pname = "termshot";
-  version = "0.2.8";
+  version = "0.2.12";
 
   src = fetchFromGitHub {
     owner = "homeport";
     repo = "termshot";
     rev = "v${version}";
-    hash = "sha256-cCtae2O9P9czivNVcytJKz3tQ41TaqokZcTOwt2v6jk=";
+    hash = "sha256-ua2tFyOjLeqOpipLoSisASqwjqGEFdkxd2qHybZ1VDU=";
   };
 
-  vendorHash = "sha256-ji2B9Gr1oQGouGH2hBpTyfjbht6bRfIeLcdTBhmmIwk=";
+  vendorHash = "sha256-JweKjKvShiimFHQwRtoVuongWqqGIPcPz77qEVNec+M=";
+
+  patches = [./go-mod.patch];
 
   ldflags = [
     "-s"
