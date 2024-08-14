From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kakounePlugins.kakoune-catppuccin: init at 2024-03-29
Date: Wed, 14 Aug 2024 13:47:07 +0000
Message-ID: <328730.rc1716962909@nixpkgs.nixlore.dev>
In-Reply-To: <328730.rc1715956508@nixpkgs.nixlore.dev>
References: <328730@nixpkgs.nixlore.dev> <328730.rc1715956508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328730#discussion_r1716962909
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins/overrides.nix b/pkgs/applications/editors/kakoune/plugins/overrides.nix
> @@ -158,4 +158,21 @@ declare-option -hidden str ansi_filter %{'"$out"'/bin/kak-ansi-filter}
> [...]
> +  kakoune-catppuccin = buildKakounePluginFrom2Nix {
> +    pname = "kakoune-catppuccin";
> +    version = "2024-03-29";
> +    src = fetchFromGitHub {
> +      owner = "catppuccin";
> +      repo = "kakoune";
> +      rev = "7f187d9da2867a7fda568b2135d29b9c00cfbb94";
> +      sha256 = "0vfpkmm111srkxshvchqfayv26qbfs85gifv5460nckww914xh39";

Done, but I think that ``pkgs/applications/editors/kakoune/plugins/update.py`` needs an update then, as I used that to generate the package and it's currently doing
``sha256 = value.src.outputHash;``
