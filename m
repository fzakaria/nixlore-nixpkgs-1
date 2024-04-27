From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redocly-cli: 1.6.0 -> 1.12.0, rename to redocly
Date: Sat, 27 Apr 2024 08:34:06 +0000
Message-ID: <304094.rc1581760755@nixpkgs.nixlore.dev>
In-Reply-To: <304094.patch.390a5cde6ade@nixpkgs.nixlore.dev>
References: <304094@nixpkgs.nixlore.dev> <304094.patch.390a5cde6ade@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304094#discussion_r1581760755
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redocly/package.nix b/pkgs/by-name/re/redocly/package.nix
> @@ -32,24 +32,27 @@ buildNpmPackage rec {
> [...]
>        --set-default REDOCLY_TELEMETRY off \
>        --set-default CI true # Silence update messages
> +
> +    # Symlink for backwards compatibility. Remove after deprecation.
> +    ln -s $out/bin/redocly $out/bin/redocly-cli
>    '';
>  
>    installCheckPhase = ''

Would be better to migrate to `passthru.tests` with `testers.testVersion`
