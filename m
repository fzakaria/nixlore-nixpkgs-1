From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages: don't depend on setup hooks' bash eval
Date: Sun, 03 Nov 2024 18:18:41 +0000
Message-ID: <352976.rc1827037320@nixpkgs.nixlore.dev>
In-Reply-To: <352976@nixpkgs.nixlore.dev>
References: <352976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352976#discussion_r1827037320
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dtw-python/default.nix b/pkgs/development/python-modules/dtw-python/default.nix
> @@ -39,10 +39,12 @@ buildPythonPackage rec {
> [...]
>  
>    # We need to run tests on real built package: https://github.com/NixOS/nixpkgs/issues/255262
> -  preCheck = "cd $out";
> -  nativeCheckInputs = [ pytestCheckHook ];
>    # tests/ are not included to output package, so we have to set path explicitly
> -  pytestFlagsArray = [ "$src/tests" ];
> +  preCheck = ''
> +    appendToVar pytestFlagsArray "$src/tests"

`$src` could be overridden with a source tarball, so pointing to the unpacked source makes better sense.

```suggestion
    appendToVar pytestFlagsArray "tests"
```

If an absolute path is required,

```suggestion
    appendToVar pytestFlagsArray "$PWD/tests"
```
