From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: getPluginList helper
Date: Tue, 15 Apr 2025 10:33:33 +0000
Message-ID: <398815.rc2044219375@nixpkgs.nixlore.dev>
In-Reply-To: <398815.rc2044145400@nixpkgs.nixlore.dev>
References: <398815@nixpkgs.nixlore.dev> <398815.rc2044145400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398815#discussion_r2044219375
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/plugins/default.nix b/pkgs/by-name/dp/dprint/plugins/default.nix
> @@ -12,28 +16,26 @@ let
> [...]
> -          ;
> +        inherit description license maintainers;
>        };
> +      buildPhase = ''
> +        mkdir -p $out
> +        cp $src $out/plugin.wasm
> +        ln -s $out/plugin.wasm $out/plugin.wasm@${sha256}
> +      '';

> `plugin.wasm@<sha256sum of plugin>`

Is this required? As far as I know, the style of sha256 suffix only used for process plugins.
