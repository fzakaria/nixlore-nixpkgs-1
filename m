From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmenu: 1.2.0 -> 1.2.1
Date: Tue, 16 Apr 2024 17:48:25 +0000
Message-ID: <303304.rc1567743652@nixpkgs.nixlore.dev>
In-Reply-To: <303304.patch.e279ead388fa@nixpkgs.nixlore.dev>
References: <303304@nixpkgs.nixlore.dev> <303304.patch.e279ead388fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303304#discussion_r1567743652
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rm/rmenu/package.nix b/pkgs/by-name/rm/rmenu/package.nix
> @@ -65,14 +65,17 @@ rustPlatform.buildRustPackage rec {
>      # fix config and theme
>      mkdir -p $out/share/rmenu
>      cp -vf $src/rmenu/public/config.yaml $out/share/rmenu/config.yaml
> -    sed -i "s@~\/\.config\/rmenu\/themes@$out\/themes@g" $out/share/rmenu/config.yaml
> -    sed -i "s@~\/\.config\/rmenu@$out\/plugins@g" $out/share/rmenu/config.yaml
> +    sed -i "s@~\/\.config\/rmenu@$out@g" $out/share/rmenu/config.yaml

Instead of sed you can use:
```
substituteInPlace $out/share/rmenu/config.yaml \
  --replace '~/.config/rmenu' '$out'
```
