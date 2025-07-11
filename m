From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temurin-{jdk, jre}: init
Date: Fri, 11 Jul 2025 08:59:27 +0000
Message-ID: <424105.rc2200126672@nixpkgs.nixlore.dev>
In-Reply-To: <424105.rc2199932180@nixpkgs.nixlore.dev>
References: <424105@nixpkgs.nixlore.dev> <424105.rc2199932180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424105#discussion_r2200126672
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/temurin/default.nix b/pkgs/development/compilers/temurin/default.nix
> @@ -0,0 +1,444 @@
> [...]
> +      configurePhase = ''
> +        runHook preConfigure
> +
> +        if [ "${featureVersion}" = "21" ] || [ "${featureVersion}" = "23" ] || [ "${featureVersion}" = "24" ]; then
> +          export SOURCE_DATE_EPOCH=315532802
> +        fi
> +
> +        bash configure \

There's only one occurrence of `bash configure` in `nixpkgs`, that led me to think this is probably not the best practice? Perhaps I am wrong too.

When I look at https://github.com/adoptium/jdk21u/blob/master/configure, I see `#!/bin/bash` which obviously doesn't exist on NixOS and the need of manually doing `bash configure`.

Perhaps it would be a good idea to change the shebang in a `preConfigure` step ? (using `patchSheBangs`)
