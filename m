From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnatcoll-python3: upgrade from Python 3.9 to Python 3.12
Date: Mon, 21 Oct 2024 18:43:55 +0000
Message-ID: <350003.rc1809325030@nixpkgs.nixlore.dev>
In-Reply-To: <350003.rc1808887882@nixpkgs.nixlore.dev>
References: <350003@nixpkgs.nixlore.dev> <350003.rc1808887882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350003#discussion_r1809325030
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ada-modules/gnatcoll/bindings.nix b/pkgs/development/ada-modules/gnatcoll/bindings.nix
> @@ -42,6 +43,24 @@ stdenv.mkDerivation rec {
>      sha256 = "00aakpmr67r72l1h3jpkaw83p1a2mjjvfk635yy5c1nss3ji1qjm";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      # Add minimal support for Python 3.11
> +      url = "https://github.com/AdaCore/gnatcoll-bindings/commit/cd650de5.patch";

I got them from jj (which was tremendously useful to check patch ordering and conflicting, as expected). I'll switch to the full hashes and do the other changes when I get back to a keyboard. Thanks for the exhaustive review @emilazy.
