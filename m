From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.*Hook: support `__structuredAttrs = true` (the easier ones)
Date: Sun, 27 Oct 2024 19:47:49 +0000
Message-ID: <351734.rc1818168970@nixpkgs.nixlore.dev>
In-Reply-To: <351734.patch.3a0f6fabff15@nixpkgs.nixlore.dev>
References: <351734@nixpkgs.nixlore.dev> <351734.patch.3a0f6fabff15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351734#discussion_r1818168970
X-GitHub-Login: wolfgangwalther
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
> +    # shellcheck disable=2154

```suggestion
    # shellcheck disable=SC2154
```
