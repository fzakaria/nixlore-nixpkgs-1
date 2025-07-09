From: "sascha8a" <sascha8a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxglove-studio: init at 2.37.0
Date: Wed, 09 Jul 2025 16:52:03 +0000
Message-ID: <417985.rc2195500107@nixpkgs.nixlore.dev>
In-Reply-To: <417985.patch.6f6eb93373d1@nixpkgs.nixlore.dev>
References: <417985@nixpkgs.nixlore.dev> <417985.patch.6f6eb93373d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417985#discussion_r2195500107
X-GitHub-Login: sascha8a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foxglove-studio/package.nix b/pkgs/by-name/fo/foxglove-studio/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +    cp -r usr/share/mime $out/share/
> +
> +    ln -s "$out/opt/Foxglove/foxglove-studio" $out/bin/foxglove-studio
> +
> +    runHook postInstall
> +  '';
> +
> +  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''

I'm sorry, but I don't quite understand the comment. Since the platform is linux, we've relaxed this.
