From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: Cross-compilation fix, various enhancements
Date: Fri, 10 May 2024 14:09:52 +0000
Message-ID: <310561.rc1596804386@nixpkgs.nixlore.dev>
In-Reply-To: <310561.patch.3f36f949d5a1@nixpkgs.nixlore.dev>
References: <310561@nixpkgs.nixlore.dev> <310561.patch.3f36f949d5a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310561#discussion_r1596804386
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
> @@ -40,8 +41,13 @@ buildGoModule {
> [...]
>  
> -    substituteInPlace $out/lib/systemd/system/caddy.service --replace "/usr/bin/caddy" "$out/bin/caddy"
> -    substituteInPlace $out/lib/systemd/system/caddy-api.service --replace "/usr/bin/caddy" "$out/bin/caddy"
> +    substituteInPlace $out/lib/systemd/system/caddy.service \
> +      --replace-fail "/usr/bin/caddy" "$out/bin/caddy"
> +    substituteInPlace $out/lib/systemd/system/caddy-api.service \
> +      --replace-fail "/usr/bin/caddy" "$out/bin/caddy"
> +  '' + lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''

This is currently inverted ("if I cannot execute binaries of the platform I'm building for: execute the binary I just built").
```suggestion
  '' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
