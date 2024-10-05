From: "con-f-use" <con-f-use@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gokey: 0.1.2-unstable-2023-11-16 -> 0.1.3
Date: Sat, 05 Oct 2024 22:19:04 +0000
Message-ID: <346749.patch.d64df4f67e37@nixpkgs.nixlore.dev>
In-Reply-To: <346749@nixpkgs.nixlore.dev>
References: <346749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346749/commits/d64df4f67e37fb851a70b39b042ba2c440439a77
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gokey/package.nix   | 12 +++++++-----
 pkgs/by-name/go/gokey/version.patch | 15 +++++++++++++++
 2 files changed, 22 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/go/gokey/version.patch

diff --git a/pkgs/by-name/go/gokey/package.nix b/pkgs/by-name/go/gokey/package.nix
index 66df20541b87..7d60299db239 100644
--- a/pkgs/by-name/go/gokey/package.nix
+++ b/pkgs/by-name/go/gokey/package.nix
@@ -1,16 +1,18 @@
 { lib, buildGoModule, fetchFromGitHub }:
-buildGoModule {
+buildGoModule rec {
   pname = "gokey";
-  version = "0.1.2-unstable-2023-11-16";
+  version = "0.1.3";
+
+  patches = [ ./version.patch ];
 
   src = fetchFromGitHub {
     owner = "cloudflare";
     repo = "gokey";
-    rev = "26fcef24d123e0eaf7b92224e6880f529f94aa9f";
-    hash = "sha256-nt4fO8NKYfRkpoC1z8zDrEZC7+fo6sU/ZOHCMHIAT58=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-pvtRSWq/vXlyUShb61aiDlis9AiQnrA2PWycr1Zw0og=";
   };
 
-  vendorHash = "sha256-ZDCoRE2oP8ANsu7jfLm3BMLzXdsq1dhsEigvwWgKk54=";
+  vendorHash = "sha256-qlP2tI6QQMjxP59zaXgx4mX9IWSrOKWmme717wDaUEc=";
 
   meta = with lib; {
     homepage = "https://github.com/cloudflare/gokey";
diff --git a/pkgs/by-name/go/gokey/version.patch b/pkgs/by-name/go/gokey/version.patch
new file mode 100644
index 000000000000..e52620da0fb6
--- /dev/null
+++ b/pkgs/by-name/go/gokey/version.patch
@@ -0,0 +1,15 @@
+diff --git a/go.mod b/go.mod
+index 50b6806..f23b2ec 100644
+--- a/go.mod
++++ b/go.mod
+@@ -1,8 +1,9 @@
+ module github.com/cloudflare/gokey
+ 
+-go 1.13
++go 1.17
+ 
+ require (
+ 	golang.org/x/crypto v0.17.0
+ 	golang.org/x/term v0.15.0
++	golang.org/x/sys v0.15.0
+ )
