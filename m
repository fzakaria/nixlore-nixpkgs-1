From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: Default `versionCheckProgram` to `mainProgram`
Date: Wed, 11 Jun 2025 12:54:40 +0000
Message-ID: <412768.rc2140061313@nixpkgs.nixlore.dev>
In-Reply-To: <412768.patch.32a6fb65a103@nixpkgs.nixlore.dev>
References: <412768@nixpkgs.nixlore.dev> <412768.patch.32a6fb65a103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412768#discussion_r2140061313
X-GitHub-Login: philiptaron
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

Let's use `nixErrorLog` instead of `echo` as that will (in future) go to Nix structured logging.
