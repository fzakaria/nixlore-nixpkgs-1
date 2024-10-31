From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazel-watcher: fix darwin build
Date: Thu, 31 Oct 2024 17:45:56 +0000
Message-ID: <352672.patch.13f67336b4ed@nixpkgs.nixlore.dev>
In-Reply-To: <352672@nixpkgs.nixlore.dev>
References: <352672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352672/commits/13f67336b4ed769cab717993bafe7bd4a220598e
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/274346443/log/tail
---
 pkgs/development/tools/bazel-watcher/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/bazel-watcher/default.nix b/pkgs/development/tools/bazel-watcher/default.nix
index f8300db3c064..eb875a4bb220 100644
--- a/pkgs/development/tools/bazel-watcher/default.nix
+++ b/pkgs/development/tools/bazel-watcher/default.nix
@@ -4,6 +4,7 @@
   buildGoModule,
   testers,
   bazel-watcher,
+  stdenv,
 }:
 
 buildGoModule rec {
@@ -19,7 +20,8 @@ buildGoModule rec {
 
   vendorHash = "sha256-0I/bvuyosN55oNSMuom4C8rVjxneUaqV19l9OMiwWhU=";
 
-  CGO_ENABLED = "0";
+  # The dependency github.com/fsnotify/fsevents requires CGO
+  CGO_ENABLED = if stdenv.hostPlatform.isDarwin then "1" else "0";
   ldflags = [
     "-s"
     "-X main.Version=${version}"
@@ -28,7 +30,10 @@ buildGoModule rec {
   subPackages = [ "cmd/ibazel" ];
 
   passthru = {
-    tests.version = testers.testVersion { package = bazel-watcher; };
+    tests.version = testers.testVersion {
+      package = bazel-watcher;
+      command = "ibazel version";
+    };
   };
 
   meta = with lib; {
