From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saman_ttf: init at 1.001
Date: Thu, 19 Jun 2025 08:19:10 +0000
Message-ID: <418061.rc2156430574@nixpkgs.nixlore.dev>
In-Reply-To: <418061.patch.6df26a5244e1@nixpkgs.nixlore.dev>
References: <418061@nixpkgs.nixlore.dev> <418061.patch.6df26a5244e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418061#discussion_r2156430574
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/saman_ttf/package.nix b/pkgs/by-name/sa/saman_ttf/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/share/fonts/truetype
> +    cp $src $out/share/fonts/truetype/SamanDere-Regular.ttf

```suggestion
    install -Dm644 $src $out/share/fonts/truetype/SamanDere-Regular.ttf
```
