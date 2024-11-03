From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.*Hook: support `__structuredAttrs = true` (the easier ones)
Date: Sun, 03 Nov 2024 16:22:03 +0000
Message-ID: <351734.rc1827016884@nixpkgs.nixlore.dev>
In-Reply-To: <351734.patch.3a0f6fabff15@nixpkgs.nixlore.dev>
References: <351734@nixpkgs.nixlore.dev> <351734.patch.3a0f6fabff15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351734#discussion_r1827016884
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/pip-install-hook.sh b/pkgs/development/interpreters/python/hooks/pip-install-hook.sh
> @@ -1,17 +1,27 @@
> [...]
> -declare -a pipInstallFlags
> +echo "Sourcing pip-install-hook"
>  
>  pipInstallPhase() {
>      echo "Executing pipInstallPhase"
>      runHook preInstall
>  
> +    # shellcheck disable=SC2154

Not blocking, but: would be nice to do a trick like that `/dev/null` thing to get declarations of all these essential variables.
