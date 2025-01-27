From: "kotatsuyaki" <kotatsuyaki@mail.kotatsu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mox: 0.0.10 -> 0.0.14
Date: Mon, 27 Jan 2025 16:54:01 +0000
Message-ID: <377351.patch.1ac75001649e@nixpkgs.nixlore.dev>
In-Reply-To: <377351@nixpkgs.nixlore.dev>
References: <377351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377351/commits/1ac75001649e3822e9caffaad85d7f1db76e9482
X-GitHub-Login: kotatsuyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mox/package.nix   | 12 ++++++++----
 pkgs/by-name/mo/mox/version.patch | 26 ++++++++++++++++++++------
 2 files changed, 28 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/mo/mox/package.nix b/pkgs/by-name/mo/mox/package.nix
index 749e4d2e4515..6c4c5addeb13 100644
--- a/pkgs/by-name/mo/mox/package.nix
+++ b/pkgs/by-name/mo/mox/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "mox";
-  version = "0.0.10";
+  version = "0.0.14";
 
   src = fetchFromGitHub {
     owner = "mjl-";
     repo = "mox";
-    rev = "v${version}";
-    hash = "sha256-BigxFlMkagw82Lkz1xMMSwAJyfSdSbeQr6G6rCaomNg=";
+    tag = "v${version}";
+    hash = "sha256-cBTY4SjQxdM5jXantLws1ckGVn3/b0/iVPFunBy09YQ=";
   };
 
   # set the version during buildtime
@@ -24,6 +24,7 @@ buildGoModule rec {
     "-s"
     "-w"
     "-X github.com/mjl-/mox/moxvar.Version=${version}"
+    "-X github.com/mjl-/mox/moxvar.VersionBare=${version}"
   ];
 
   meta = {
@@ -31,6 +32,9 @@ buildGoModule rec {
     mainProgram = "mox";
     homepage = "https://github.com/mjl-/mox";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = with lib.maintainers; [
+      dit7ya
+      kotatsuyaki
+    ];
   };
 }
diff --git a/pkgs/by-name/mo/mox/version.patch b/pkgs/by-name/mo/mox/version.patch
index c842275ac9e4..66dc48c0e864 100644
--- a/pkgs/by-name/mo/mox/version.patch
+++ b/pkgs/by-name/mo/mox/version.patch
@@ -1,24 +1,37 @@
 diff --git a/moxvar/version.go b/moxvar/version.go
-index 8c6bac8..69b5f7c 100644
+index 0b69cd9..9a5a5da 100644
 --- a/moxvar/version.go
 +++ b/moxvar/version.go
-@@ -1,38 +1,5 @@
+@@ -1,51 +1,6 @@
  // Package moxvar provides the version number of a mox build.
  package moxvar
- 
+
 -import (
+-	"runtime"
 -	"runtime/debug"
 -)
 -
 -// Version is set at runtime based on the Go module used to build.
--var Version = "(devel)"
++// Version and VersionBare are set via a build flag.
+ var Version string
+-
+-// VersionBare does not add a "+modifications", goversion or other suffix to the version.
+-var VersionBare string
 -
 -func init() {
+-	Version = "(devel)"
+-	VersionBare = "(devel)"
+-
+-	defer func() {
+-		Version += "-" + runtime.Version()
+-	}()
+-
 -	buildInfo, ok := debug.ReadBuildInfo()
 -	if !ok {
 -		return
 -	}
 -	Version = buildInfo.Main.Version
+-	VersionBare = buildInfo.Main.Version
 -	if Version == "(devel)" {
 -		var vcsRev, vcsMod string
 -		for _, setting := range buildInfo.Settings {
@@ -32,6 +45,7 @@ index 8c6bac8..69b5f7c 100644
 -			return
 -		}
 -		Version = vcsRev
+-		VersionBare = vcsRev
 -		switch vcsMod {
 -		case "false":
 -		case "true":
@@ -41,5 +55,5 @@ index 8c6bac8..69b5f7c 100644
 -		}
 -	}
 -}
-+// Version is set via a build flag
-+var Version string;
++var VersionBare string
+\ No newline at end of file
