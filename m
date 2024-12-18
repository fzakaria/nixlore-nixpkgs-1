From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fontforge: fix error: Core python package 'pkg_resources' not found: Cannot discover plugins
Date: Wed, 18 Dec 2024 16:43:51 +0000
Message-ID: <355789.rc1890542833@nixpkgs.nixlore.dev>
In-Reply-To: <355789.patch.06fc75a3a442@nixpkgs.nixlore.dev>
References: <355789@nixpkgs.nixlore.dev> <355789.patch.06fc75a3a442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355789#discussion_r1890542833
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fontforge/default.nix b/pkgs/tools/misc/fontforge/default.nix
> @@ -46,16 +71,40 @@ stdenv.mkDerivation rec {
> [...]
> +  ];
> +  buildInputs =
> +    [
> +      readline
> +      uthash
> +      woff2
> +      zeromq
> +      py

I'll test this out, but I think this should be in a `withPython` conditional.
