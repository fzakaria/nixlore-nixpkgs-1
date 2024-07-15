From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stalwart-mail: package and configure webadmin
Date: Mon, 15 Jul 2024 11:28:26 +0000
Message-ID: <314820.rc1677677643@nixpkgs.nixlore.dev>
In-Reply-To: <314820.patch.880bd89c4d09@nixpkgs.nixlore.dev>
References: <314820@nixpkgs.nixlore.dev> <314820.patch.880bd89c4d09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314820#discussion_r1677677643
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-mail/package.nix b/pkgs/by-name/st/stalwart-mail/package.nix
> @@ -76,12 +81,13 @@ rustPlatform.buildRustPackage {
> [...]
>    postInstall = ''
> -    mkdir -p $out/etc/stalwart
> +    mkdir -p $out/etc/stalwart $out/share/web
>      cp resources/config/spamfilter.toml $out/etc/stalwart/spamfilter.toml
>      cp -r resources/config/spamfilter $out/etc/stalwart/
>  
> -    mkdir -p $out/lib/systemd/system
> +    cp ${webadmin} $out/share/web/webadmin.zip

```suggestion
    ln -s ${webadmin} $out/share/web/webadmin.zip
```
