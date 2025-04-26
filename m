From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ctestCheckHook: init, {pdal,gifticlib,zynaddsubfx}: migrate to ctestCheckHook
Date: Sat, 26 Apr 2025 15:40:25 +0000
Message-ID: <379426.rc2061406868@nixpkgs.nixlore.dev>
In-Reply-To: <379426.rc2061325750@nixpkgs.nixlore.dev>
References: <379426@nixpkgs.nixlore.dev> <379426.rc2061325750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379426#discussion_r2061406868
X-GitHub-Login: alyssais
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

A file in NIX_BUILD_TOP would also be fine — we're more in control there.
