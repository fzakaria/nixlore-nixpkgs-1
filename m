From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl_gamecontrollerdb: init at 0-unstable-2025-06-14
Date: Thu, 24 Apr 2025 23:06:51 +0000
Message-ID: <348358.rc2059358418@nixpkgs.nixlore.dev>
In-Reply-To: <348358.patch.f4841c2e68ab@nixpkgs.nixlore.dev>
References: <348358@nixpkgs.nixlore.dev> <348358.patch.f4841c2e68ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348358#discussion_r2059358418
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix b/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  dontBuild = true;
> +  dontConfigure = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm644 gamecontrollerdb.txt -t $out/share
> +    install -Dm644 LICENSE -t $out/share/licenses/${finalAttrs.pname}

Using pname like this is an anti pattern and discouraged.
