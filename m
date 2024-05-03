From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] psysh: 0.11.21 -> 0.12.3 + build-support/php: update
Date: Fri, 03 May 2024 07:17:57 +0000
Message-ID: <308608.rc1588826102@nixpkgs.nixlore.dev>
In-Reply-To: <308608.patch.7a3eb2e56f65@nixpkgs.nixlore.dev>
References: <308608@nixpkgs.nixlore.dev> <308608.patch.7a3eb2e56f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308608#discussion_r1588826102
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/hooks/composer-install-hook.sh b/pkgs/build-support/php/hooks/composer-install-hook.sh
> @@ -23,6 +23,10 @@ composerInstallConfigureHook() {
>          cp "$composerLock" composer.lock
>      fi
>  
> +    chmod +w composer.{json,lock}
> +    cp ${composerRepository}/composer.{json,lock} .

This makes the two lock checks below redundant.
