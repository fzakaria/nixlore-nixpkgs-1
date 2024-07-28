From: "antholeole" <antholeole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kakounePlugins.hop-kak: init at 0.2.0
Date: Sun, 28 Jul 2024 19:10:25 +0000
Message-ID: <328538.rc1694307649@nixpkgs.nixlore.dev>
In-Reply-To: <328538.rc1693829718@nixpkgs.nixlore.dev>
References: <328538@nixpkgs.nixlore.dev> <328538.rc1693829718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328538#discussion_r1694307649
X-GitHub-Login: antholeole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/wrapper.nix b/pkgs/applications/editors/kakoune/wrapper.nix
> @@ -14,10 +14,17 @@ in
> [...]
> +      mkdir -p $out/share/kak/bin
> +
>        # location of kak binary is used to find ../share/kak/autoload,
>        # unless explicitly overriden with KAKOUNE_RUNTIME
>        rm "$out/bin/kak"
> -      makeWrapper "${kakoune}/bin/kak" "$out/bin/kak" --set KAKOUNE_RUNTIME "$out/share/kak"
> +      makeWrapper "${kakoune}/bin/kak" "$out/bin/kak" \
> +        --set KAKOUNE_RUNTIME "$out/share/kak" \

Good pointer. I tested and it seems that if i put hop-kak binary into that directory, it actually picks it up without a kak/share directory. I'm going to keep it where it is though w/ the path modification, because that directory may get polluted if a user installs many binary-based plugins. Either way, this is a user-invisible change, so if this turns out to be a bad decision we can revert it in the future without too much hassle.
