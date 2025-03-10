From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x11iddle: drop
Date: Mon, 10 Mar 2025 13:19:34 +0000
Message-ID: <388568.rc1987271085@nixpkgs.nixlore.dev>
In-Reply-To: <388568.rc1987163478@nixpkgs.nixlore.dev>
References: <388568@nixpkgs.nixlore.dev> <388568.rc1987163478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388568#discussion_r1987271085
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/x1/x11idle/package.nix b/pkgs/by-name/x1/x11idle/package.nix
> @@ -6,12 +6,12 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
>    version = "9.2.4";
>    pname = "x11idle-org";
>  
>    src = fetchurl {
> -    url = "https://code.orgmode.org/bzg/org-mode/raw/release_${version}/contrib/scripts/x11idle.c";
> +    url = "https://code.orgmode.org/bzg/org-mode/raw/release_${finalAttrs.version}/contrib/scripts/x11idle.c";
>      sha256 = "0fc5g57xd6bmghyl214gcff0ni3idv33i3gkr339kgn1mdjljv5g";

There are two options afaik. 
1) Remove this package. This seems feasible because it is a leaf package; nothing depends on it, otherwise `nixpkgs-review` would've built more packages than just this one.
2) Try to find a new file with the same source code. I've found [this one](https://orgmode.org/worg/code/scripts/x11idle.c), and have compared that it is indeed the same, down to the same formatting mistakes. By doing so, we kick the can further down the road, waiting for this upstream to disappear as well 😄 
This is upstream especially egregious, as I suspect we're not meant to see this file, as the repository that contains it will serve a [403](https://orgmode.org/worg/code/) if you try to access it.
