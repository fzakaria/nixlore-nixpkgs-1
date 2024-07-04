From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.autoprefixer: Migrate from node-packages
Date: Thu, 04 Jul 2024 04:54:53 +0000
Message-ID: <322503.rc1665118222@nixpkgs.nixlore.dev>
In-Reply-To: <322503.patch.88ca48b76aa6@nixpkgs.nixlore.dev>
References: <322503@nixpkgs.nixlore.dev> <322503.patch.88ca48b76aa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322503#discussion_r1665118222
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autoprefixer/package.nix b/pkgs/by-name/au/autoprefixer/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  installPhase = ''
> +    mkdir $out
> +    mv bin/ $out
> +    mv lib/ $out
> +    mv node_modules/ $out
> +    mv data/ $out
> +    mv package.json $out
> +  '';

```suggestion
    mv package.json $out

    runHook postInstall
  '';
```
Please add runHook if you override the default phases.
