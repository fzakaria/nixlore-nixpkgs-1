From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild: fix issues when using `--target-host`
Date: Fri, 05 Jan 2024 19:16:38 +0000
Message-ID: <277642.rc1443287152@nixpkgs.nixlore.dev>
In-Reply-To: <277642.patch.cd610942344d@nixpkgs.nixlore.dev>
References: <277642@nixpkgs.nixlore.dev> <277642.patch.cd610942344d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277642#discussion_r1443287152
X-GitHub-Login: roberth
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

This function is really hard to follow.
I think it's ok to duplicate the implementation of `targetHostCmd`. It's only five lines, and it'd be so much easier to understand that it's also easier to change coherently.
