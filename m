From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outils: 0.10 -> 0.13
Date: Sat, 24 Feb 2024 22:43:39 +0000
Message-ID: <290945.rc1501709066@nixpkgs.nixlore.dev>
In-Reply-To: <290945.patch.9a2784c65292@nixpkgs.nixlore.dev>
References: <290945@nixpkgs.nixlore.dev> <290945.patch.9a2784c65292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290945#discussion_r1501709066
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/outils/default.nix b/pkgs/tools/misc/outils/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "0.13";
>  
>    src = fetchFromGitHub {
>      owner = "leahneukirchen";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-xYjILa0Km57q/xNP+M34r29WLGC15tzUNoUgPzQTtIs=";
> +    sha256 = "sha256-FokJytwQsbGsryBzyglpb1Hg3wti/CPQTOfIGIz9ThA=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.

More info: https://nixos.org/manual/nixpkgs/stable/#fetchurl

> Nixpkgs contributors are currently recommended to use hash.
