From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lug-helper: init at 2.18
Date: Sat, 17 Aug 2024 22:14:07 +0000
Message-ID: <331526.rc1720841350@nixpkgs.nixlore.dev>
In-Reply-To: <331526.patch.1a3888a088a0@nixpkgs.nixlore.dev>
References: <331526@nixpkgs.nixlore.dev> <331526.patch.1a3888a088a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331526#discussion_r1720841350
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lug-helper/package.nix b/pkgs/by-name/lu/lug-helper/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  postInstall = ''
> +    mkdir -p $out/bin
> +    mkdir -p $out/share/lug-helper
> +    mkdir -p $out/share/pixmaps
> +
> +    cp lug-helper.sh $out/bin/lug-helper
> +    cp -r lib/* $out/share/lug-helper/
> +    cp lug-logo.png $out/share/pixmaps/lug-helper.png

```suggestion
    install -Dm755 lug-helper.sh $out/bin/lug-helper
    install -Dm644 lug-logo.png $out/share/pixmaps/lug-helper.png
    install -Dm644 lib/* -t $out/share/lug-helper

```
