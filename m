From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] positron-bin: init at 2024.11.0-116
Date: Mon, 28 Oct 2024 00:05:26 +0000
Message-ID: <345140.rc1818221190@nixpkgs.nixlore.dev>
In-Reply-To: <345140.r2397669897@nixpkgs.nixlore.dev>
References: <345140@nixpkgs.nixlore.dev> <345140.r2397669897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345140#discussion_r1818221190
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/positron/package.nix b/pkgs/by-name/po/positron/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +    mkdir -p $out/share
> +  '';
> +
> +  installPhase =
> +    if stdenv.hostPlatform.isDarwin then
> +      ''
> +        mkdir -p $out/Applications $out/bin
> +        cp -r . $out/Applications/Positron.app

```suggestion
        mkdir -p "$out/Applications" "$out/bin"
        cp -r . "$out/Applications/Positron.app"
```
