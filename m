From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Wed, 30 Apr 2025 01:08:50 +0000
Message-ID: <309327.rc2067698477@nixpkgs.nixlore.dev>
In-Reply-To: <309327.patch.3be662c31b6c@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev> <309327.patch.3be662c31b6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#discussion_r2067698477
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olympus/package.nix b/pkgs/by-name/ol/olympus/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +    installPhase = ''
> +      mkdir -p $out/bin
> +      makeWrapper ${lib.getExe olympus-unwrapped} $out/bin/olympus \
> +        --set-default OLYMPUS_CELESTE_WRAPPER "${wrapper-to-env celesteWrapper}" \
> +        --set-default OLYMPUS_LOENN_WRAPPER "${wrapper-to-env loennWrapper}"  \
> +        --set-default OLYMPUS_MINIINSTALLER_WRAPPER "${miniinstaller-wrapper}" \
> +        --set-default OLYMPUS_SKIP_SCHEME_HANDLER_CHECK "${if skipHandlerCheck then "1" else "0"}"

Put these in `postBuild` of the `symlinkJoin` call. No need for the `mkdir` (because it is already created when creating the symlinks). Use `wrapProgram` instead of `makeWrapper` (because `$out/bin/olympus` already exists).
