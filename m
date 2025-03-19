From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib, treewide: introduce `repoRevToName` and use it to cleanup most `fetch*` functions
Date: Wed, 19 Mar 2025 12:51:47 +0000
Message-ID: <316668.rc2003258738@nixpkgs.nixlore.dev>
In-Reply-To: <316668.rc1676960144@nixpkgs.nixlore.dev>
References: <316668@nixpkgs.nixlore.dev> <316668.rc1676960144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316668#discussion_r2003258738
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -254,6 +254,62 @@ let
> [...]
> +  # Transform a URL (or path, or string) into a clean package name.
> +  urlToName = url:
> +    let
> +      inherit (builtins) stringLength;
> +      base = baseNameOf (lib.removeSuffix "/" (lib.last (lib.splitString ":" (toString url))));
> +      # chop away one git or archive-related extension
> +      removeExt = name: let
> +          matchExt = builtins.match "(.*)\\.(git|tar|zip|gz|tgz|bz|tbz|bz2|tbz2|lzma|txz|xz|zstd)" name;

Agreed. Done.
