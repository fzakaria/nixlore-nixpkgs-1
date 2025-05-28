From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: add `versionCheckKeepEnvironment` parameter
Date: Wed, 28 May 2025 14:31:23 +0000
Message-ID: <411609.rc2112070256@nixpkgs.nixlore.dev>
In-Reply-To: <411609.rc2112066169@nixpkgs.nixlore.dev>
References: <411609@nixpkgs.nixlore.dev> <411609.rc2112066169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411609#discussion_r2112070256
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/versionCheckHook/hook.sh b/pkgs/by-name/ve/versionCheckHook/hook.sh
> @@ -5,6 +5,7 @@ _handleCmdOutput(){
>          --chdir=/ \
>          --argv0="$(basename "${command[0]}")" \
>          $( [[ -z "$3" || "$3" = "0" ]] && echo --ignore-environment ) \
> +        $(for var in $4; do echo "$var=$(eval "echo -n \"\$$var\"")"; done) \

Thanks, thats exactly what I was looking for!
