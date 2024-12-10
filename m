From: "lromor" <lromor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel_7: Inconsistent behavior between `nix-shell` and `nix develop`
Date: Tue, 10 Dec 2024 11:06:19 +0000
Message-ID: <359895.c2531256898@nixpkgs.nixlore.dev>
In-Reply-To: <359895@nixpkgs.nixlore.dev>
References: <359895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359895#issuecomment-2531256898
X-GitHub-Login: lromor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I am also now observing the same behavior for both.
I decided to use my own patch for bazel:
```
diff --git a/src/main/java/com/google/devtools/build/lib/shell/JavaSubprocessFactory.java b/src/main/java/com/google/devtools/build/lib/shell/JavaSubprocessFactory.java
index 649647c..9753759 100755
--- a/src/main/java/com/google/devtools/build/lib/shell/JavaSubprocessFactory.java
+++ b/src/main/java/com/google/devtools/build/lib/shell/JavaSubprocessFactory.java
@@ -165,7 +165,7 @@ public class JavaSubprocessFactory implements SubprocessFactory {
     }
     builder.command(argv);
     if (params.getEnv() != null) {
-      builder.environment().clear();
+      //builder.environment().clear();
       builder.environment().putAll(params.getEnv());
     }
 
 ```
I just extracted the env part of the patch that I care about. This allows the following rules and their toolchains to be supported out of the box:

https://github.com/bazel-contrib/rules_go
https://github.com/aspect-build/rules_js
https://github.com/bazelbuild/rules_python

I also managed to port to nix (by patching it in a shell):
https://github.com/bazel-contrib/toolchains_llvm 

The reason I need the env to be passed through the build env is to allow the NIX_LD_LIBRARY_PATH to work on pulled binaries.
