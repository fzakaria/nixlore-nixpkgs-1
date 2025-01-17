From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hawkthorne-journey: init at 1.1.0
Date: Fri, 17 Jan 2025 13:34:05 +0000
Message-ID: <374513.rc1920200469@nixpkgs.nixlore.dev>
In-Reply-To: <374513.patch.c7c6b372e94e@nixpkgs.nixlore.dev>
References: <374513@nixpkgs.nixlore.dev> <374513.patch.c7c6b372e94e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374513#discussion_r1920200469
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hawkthorne-journey/package.nix b/pkgs/by-name/ha/hawkthorne-journey/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +    buildPhase = ''
> +      go build -mod=mod -o tmx2lua
> +    '';
> +
> +    installPhase = ''
> +      mkdir -p $out/bin
> +      cp tmx2lua $out/bin/
> +    '';

Isn't that the default behavior of `buildGoModule` ?
If it's not the case and you have to keep this, then add the `pre`/`post` hooks.
