From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat-extras: 2023.06.15 -> 2024.02.12
Date: Fri, 16 Feb 2024 13:07:19 +0000
Message-ID: <288611.rc1492431590@nixpkgs.nixlore.dev>
In-Reply-To: <288611.patch.92d048aec6be@nixpkgs.nixlore.dev>
References: <288611@nixpkgs.nixlore.dev> <288611.patch.92d048aec6be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288611#discussion_r1492431590
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bat-extras/default.nix b/pkgs/tools/misc/bat-extras/default.nix
> @@ -28,13 +28,13 @@ let
> [...]
> +    version = "2024.02.12";
>  
>      src = fetchFromGitHub {
>        owner  = "eth-p";
>        repo   = pname;
>        rev    = "v${version}";
> -      sha256 = "sha256-dBrnUIG3EuEgDZBbzrspP5UReiUKjrMSYIe5QtZ0/tU=";
> +      sha256 = "sha256-EPDGQkwwxYFTJPJtwSkVrpBf27+VlMd/nqEkJupHlyA=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.

More info: https://nixos.org/manual/nixpkgs/stable/#fetchurl

> Nixpkgs contributors are currently recommended to use hash.
