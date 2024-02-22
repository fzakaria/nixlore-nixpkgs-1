From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python/hooks/setuptools-build-hook.sh:_use_`--p?= =?utf-8?q?arallel`_flag_only_for=E2=80=A6?=
Date: Thu, 22 Feb 2024 21:29:10 +0000
Message-ID: <288407.rc1499957429@nixpkgs.nixlore.dev>
In-Reply-To: <288407.patch.187ac583a009@nixpkgs.nixlore.dev>
References: <288407@nixpkgs.nixlore.dev> <288407.patch.187ac583a009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288407#discussion_r1499957429
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh b/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh
> @@ -12,7 +12,9 @@ setuptoolsBuildPhase() {
>          args+="$setupPyGlobalFlags"
>      fi
>      if [ -n "$enableParallelBuilding" ]; then
> -        setupPyBuildFlags+=" --parallel $NIX_BUILD_CORES"
> +        if [ -v "$setuptools_has_parallel" ]; then

I think `-v` requires a variable name like `setuptools_has_parallel`, not the expansion like `"$setuptools_has_parallel"`:

```
$ a=; [ -v "$a" ] && echo ok || echo unset
unset
$ a=1; [ -v "$a" ] && echo ok || echo unset
unset
```

If we use the variable name it's almost ok, but the problem is that empty string assignment is still an assignment:

```
$ a=; [ -v a ] && echo ok || echo unset
ok
$ a=1; [ -v a ] && echo ok || echo unset
ok
```
