From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages: don't depend on setup hooks' bash eval
Date: Sun, 03 Nov 2024 18:31:29 +0000
Message-ID: <352976.rc1827039424@nixpkgs.nixlore.dev>
In-Reply-To: <352976.rc1827037320@nixpkgs.nixlore.dev>
References: <352976@nixpkgs.nixlore.dev> <352976.rc1827037320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352976#discussion_r1827039424
X-GitHub-Login: wolfgangwalther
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

Hm. I think the second one could work, because it's expanded before the `cd $out` in the next line. But I don't think this makes it any easier to understand - in fact the contrary.

Note that in this case the `pytestFlagsArray` was already set to `"$src/tests"` and I am just using that to a hook. So I'd rather stay with what was there before in this case?
