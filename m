From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-watcher: fix darwin build
Date: Fri, 01 Nov 2024 19:31:31 +0000
Message-ID: <352672.c2452470475@nixpkgs.nixlore.dev>
In-Reply-To: <352672@nixpkgs.nixlore.dev>
References: <352672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352672#issuecomment-2452470475
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To fix tests following should help
```diff
diff --git a/pkgs/development/tools/bazel-watcher/default.nix b/pkgs/development/tools/bazel-watcher/default.nix
index 70c20550ec6c..429d5a7a051d 100644
--- a/pkgs/development/tools/bazel-watcher/default.nix
+++ b/pkgs/development/tools/bazel-watcher/default.nix
@@ -30,7 +30,7 @@ buildGoModule rec {
   subPackages = [ "cmd/ibazel" ];
 
   passthru = {
-    tests.version = testers.testVersion { package = bazel-watcher; };
+    tests.version = testers.testVersion { package = bazel-watcher; command = "ibazel version"; };
   };
 
   meta = with lib; {

```
