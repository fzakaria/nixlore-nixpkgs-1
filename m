From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild: fix issues when using `--target-host`
Date: Sat, 06 Jan 2024 02:24:15 +0000
Message-ID: <277642.rc1443566428@nixpkgs.nixlore.dev>
In-Reply-To: <277642.rc1443287152@nixpkgs.nixlore.dev>
References: <277642@nixpkgs.nixlore.dev> <277642.rc1443287152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277642#discussion_r1443566428
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -192,6 +194,23 @@ targetHostCmd() {
> [...]
> +    targetHostCmd "$@"
> +    ret=$?
> +
> +    if [[ -n "$restoreMaybeSudo" ]]; then
> +        maybeSudo=("${previousMaybeSudo[@]}")
> +    fi
> +    return $ret
> +}

I've rewritten the function to be a lot simpler :+1:
