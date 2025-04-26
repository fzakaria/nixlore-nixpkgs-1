From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ctestCheckHook: init, {pdal,gifticlib,zynaddsubfx}: migrate to ctestCheckHook
Date: Sat, 26 Apr 2025 14:14:31 +0000
Message-ID: <379426.rc2061331151@nixpkgs.nixlore.dev>
In-Reply-To: <379426.rc2061325750@nixpkgs.nixlore.dev>
References: <379426@nixpkgs.nixlore.dev> <379426.rc2061325750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379426#discussion_r2061331151
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ct/ctestCheckHook/ctest-check-hook.sh b/pkgs/by-name/ct/ctestCheckHook/ctest-check-hook.sh
> @@ -0,0 +1,44 @@
> [...]
> +        "--output-on-failure"
> +    )
> +
> +    local disabledTestsArray=()
> +    concatTo disabledTestsArray disabledTests
> +
> +    if [ ${#disabledTestsArray[@]} -ne 0 ]; then
> +        local ctestExcludedTestsFile=.ctest-excluded-tests

I thought about it initially, but there was similar discussion for the recently added `tmpDirAsHomeHook` https://github.com/NixOS/nixpkgs/pull/370869#discussion_r1913355349. I sort of went with the precedent set there and didn't over-engineer a solution. 

One argument against mktemp is that manual invocations of `checkPhase` would spam new files in the build directory. It could be worked around by deleting the file afterwards (or in a trap), but that sounds a bit like over-engineering.
