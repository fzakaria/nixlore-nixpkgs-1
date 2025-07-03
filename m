From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxglove-studio: init at 2.37.0
Date: Thu, 03 Jul 2025 16:30:07 +0000
Message-ID: <417985.rc2183216866@nixpkgs.nixlore.dev>
In-Reply-To: <417985.patch.6f6eb93373d1@nixpkgs.nixlore.dev>
References: <417985@nixpkgs.nixlore.dev> <417985.patch.6f6eb93373d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417985#discussion_r2183216866
X-GitHub-Login: kachick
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

```suggestion
  postFixup = ''
```

Can we relax this, since the platform is restricted?

https://github.com/NixOS/nixpkgs/pull/417985/files#diff-2c1fa3b92ea685ffeaa683baaa113244089f20363ab670734197ec90d880bba8R93
