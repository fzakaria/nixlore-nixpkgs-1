From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib, treewide: introduce `repoRevToName` and use it to cleanup most `fetch*` functions
Date: Sat, 13 Jul 2024 22:11:04 +0000
Message-ID: <316668.rc1676959787@nixpkgs.nixlore.dev>
In-Reply-To: <316668.patch.7c8a4efb688b@nixpkgs.nixlore.dev>
References: <316668@nixpkgs.nixlore.dev> <316668.patch.7c8a4efb688b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316668#discussion_r1676959787
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -254,6 +254,62 @@ let
> [...]
>      };
>  
> +  # urlToName : (URL | Path | String) -> String
> +  #
> +  # Transform a URL (or path, or string) into a clean package name.
> +  urlToName = url:
> +    let
> +      inherit (builtins) stringLength;

I'd add an `inherit` to the inherits section at the top from `lib.strings`. @infinisil expressed the preference that all possible functions be sourced from `lib` instead of `builtins`, so that they can be overridden.
