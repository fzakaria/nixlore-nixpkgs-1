From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] macOS support for NixOS tests
Date: Sat, 02 Mar 2024 03:10:32 +0000
Message-ID: <282401.rc1509873722@nixpkgs.nixlore.dev>
In-Reply-To: <282401.patch.724e0212b560@nixpkgs.nixlore.dev>
References: <282401@nixpkgs.nixlore.dev> <282401.patch.724e0212b560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282401#discussion_r1509873722
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -243,6 +243,16 @@ let
>        };
>      } else throw "x86_64 Darwin package set can only be used on Darwin systems.";
>  
> +    # If already linux: the same package set unaltered
> +    # Otherwise, return a natively built linux package set for the current cpu architecture string.
> +    # (ABI and other details will be set to the default for the cpu/os pair)
> +    pkgsLinux =

I think this might be running into the same issue as when you were using `pkgsLocal` (https://github.com/NixOS/nixpkgs/pull/282401#discussion_r1461062860). ofborg might be happier if you exclude `pkgsLinux` from https://github.com/NixOS/nixpkgs/blob/1b439a273dadd4c675e81a0e05abbc9258889c02/pkgs/top-level/release-attrpaths-superset.nix

(if the label comes back, that'll be confirmation, but I don't think it'd be harmful to add it to that list before that happens)
