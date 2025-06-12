From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: Default `versionCheckProgram` to `mainProgram`
Date: Thu, 12 Jun 2025 13:13:30 +0000
Message-ID: <412768.rc2142706906@nixpkgs.nixlore.dev>
In-Reply-To: <412768.rc2140061313@nixpkgs.nixlore.dev>
References: <412768@nixpkgs.nixlore.dev> <412768.rc2140061313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412768#discussion_r2142706906
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/versionCheckHook/hook.sh b/pkgs/by-name/ve/versionCheckHook/hook.sh
> @@ -38,18 +38,23 @@ versionCheckHook(){
> [...]
> -        fi
> -    else
> +    if [[ ! -z "${versionCheckProgram-}" ]]; then
>          cmdProgram="$versionCheckProgram"
> +    elif [[ ! -z "${NIX_MAIN_PROGRAM-}" ]]; then
> +        cmdProgram="${!outputBin}/bin/${NIX_MAIN_PROGRAM}"
> +    elif [[ ! -z "${pname-}" ]]; then
> +        echo "versionCheckHook: Package \`${pname}\` does not have the \`meta.mainProgram\` attribute." \

Doing this would require a minor refactoring of `hook.sh`; `nixErrorLog` adds the function name to its output, so my tests with `hello/package.nix` result in 

```console
hello> ERROR: versionCheckHook: Package `hello` does not have the `meta.mainProgram` attribute. We'll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Should the binary that outputs the intended version differ from `meta.mainProgram`, consider setting `versionCheckProgram` instead.
hello> ERROR: _handleCmdOutput: Did not find version 2.12.2 in the output of the command /nix/store/hfyifw0xr850alxmm72fhfl44q6377cs-hello-2.12.2/bin/hello --help
hello> ERROR: _handleCmdOutput: Usage: hello [OPTION]...
```

Note the `ERROR: versionCheckHook:`, but also `ERROR: _handleCmdOutput`.
Shall we stick to `echo >&2` instead, and use `nixErrorLog` in another PR?
