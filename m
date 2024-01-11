From: "Peter Kolloch" <peter.kolloch@nexxiot.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazel-watcher: set GOPROXY for fetching deps
Date: Thu, 11 Jan 2024 18:45:24 +0000
Message-ID: <280329.patch.bb8d80f980fa@nixpkgs.nixlore.dev>
In-Reply-To: <280329@nixpkgs.nixlore.dev>
References: <280329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280329/commits/bb8d80f980fa238760bd2c901920c3f9f9d7d350
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #253706
---
 pkgs/development/tools/bazel-watcher/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/bazel-watcher/default.nix b/pkgs/development/tools/bazel-watcher/default.nix
index 3805111268e4..4be2c53ab10e 100644
--- a/pkgs/development/tools/bazel-watcher/default.nix
+++ b/pkgs/development/tools/bazel-watcher/default.nix
@@ -50,6 +50,10 @@ buildBazelPackage rec {
   fetchAttrs = {
     inherit patches;
 
+    preHook = ''
+      export GOPROXY=https://proxy.golang.org,direct
+    '';
+
     preBuild = ''
       patchShebangs .
 
