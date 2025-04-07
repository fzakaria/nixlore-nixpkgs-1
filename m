From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: simplify usage of headers
Date: Mon, 07 Apr 2025 20:05:49 +0000
Message-ID: <385341.rc2031934300@nixpkgs.nixlore.dev>
In-Reply-To: <385341.patch.6da0232e3cb5@nixpkgs.nixlore.dev>
References: <385341@nixpkgs.nixlore.dev> <385341.patch.6da0232e3cb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385341#discussion_r2031934300
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
> @@ -213,11 +212,8 @@ in
> [...]
>  
> -    # Create reproducible tarball, per instructions at https://reproducible-builds.org/docs/archives/
> -    tar --sort=name \
> -      --mtime="@$SOURCE_DATE_EPOCH" \
> -      --owner=0 --group=0 --numeric-owner \
> -      -czf $headers -C out/Release/gen node_headers
> +    mkdir -p $headers
> +    cp -r out/Release/gen/node_headers $headers/

This is very likely incorrect: the include directory would be placed in `$headers/node_headers/include` instead of `$headers/include`.

Either don't do `mkdir -p $headers`
or do `cp -r out/Release/gen/node_headers/* $headers/`

I think the latter is more obvious, though I leave it to your judgement.
