From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kakounePlugins.hop-kak: init at 0.2.0
Date: Sat, 27 Jul 2024 05:08:48 +0000
Message-ID: <328538.rc1693829718@nixpkgs.nixlore.dev>
In-Reply-To: <328538.patch.e4da18a6923e@nixpkgs.nixlore.dev>
References: <328538@nixpkgs.nixlore.dev> <328538.patch.e4da18a6923e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328538#discussion_r1693829718
X-GitHub-Login: philiptaron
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

This environment variable is read here: https://github.com/mawww/kakoune/blob/master/src/main.cc#L202-L214
