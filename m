From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlton: 20210117 -> 20241230
Date: Tue, 20 May 2025 00:08:25 +0000
Message-ID: <408460.c2892547639@nixpkgs.nixlore.dev>
In-Reply-To: <408460@nixpkgs.nixlore.dev>
References: <408460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408460#issuecomment-2892547639
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `real` failure shouldn't affect the result and it's a [known](https://github.com/MLton/mlton/issues/597#issuecomment-2566409633) issue in upstream due to a difference in IEEE-754 interpretation (the test is [whitelisted](https://github.com/MLton/mlton/blob/on-20241230-release/regression/whitelist)).

The `socket` failure is due to sandbox enabled on the community builder (I was able to build the package on my own laptop where the sandbox is not enabled). You can work around this issue with the following patch:

```diff
diff --git a/pkgs/development/compilers/mlton/from-git-source.nix b/pkgs/development/compilers/mlton/from-git-source.nix
index 922ff25c77a2..1c135d874749 100644
--- a/pkgs/development/compilers/mlton/from-git-source.nix
+++ b/pkgs/development/compilers/mlton/from-git-source.nix
@@ -30,6 +30,8 @@ stdenv.mkDerivation {
   # build fails otherwise
   enableParallelBuilding = false;

+  __darwinAllowLocalNetworking = true;
+
   preBuild = ''
     find . -type f | grep -v -e '\.tgz''$' | xargs sed -i "s@/usr/bin/env bash@$(type -p bash)@"
     sed -i "s|/tmp|$TMPDIR|" bin/regression
```

With the patch, I am able to build the package on the community builder machine too.

```
$ ./result/bin/mlton
MLton 20241230 on-20241230-release
```
