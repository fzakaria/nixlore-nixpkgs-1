From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doom64ex-minus: init at 1
Date: Thu, 05 Jun 2025 14:15:44 +0000
Message-ID: <303690.rc2128970390@nixpkgs.nixlore.dev>
In-Reply-To: <303690.patch.2e63e5e51d23@nixpkgs.nixlore.dev>
References: <303690@nixpkgs.nixlore.dev> <303690.patch.2e63e5e51d23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303690#discussion_r2128970390
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doom64ex-minus/package.nix b/pkgs/by-name/do/doom64ex-minus/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm444 -t $out/share/doom64ex-minus $src/doom64ex-minus.wad $src/doomsnd.sf2
> +    installBin doom64ex-minus
> +    installManPage $src/doom64ex-minus.6
> +    runHook postInstall
> +  '';

The `Makefile` now defines `install` target so this custom phase is no longer necessary.
```suggestion
```
