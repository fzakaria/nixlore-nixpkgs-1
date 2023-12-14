From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.jaxtyping: 0.2.23 -> 0.2.24
Date: Thu, 14 Dec 2023 03:54:05 +0000
Message-ID: <270504.rc1426144772@nixpkgs.nixlore.dev>
In-Reply-To: <270504.rc1421676605@nixpkgs.nixlore.dev>
References: <270504@nixpkgs.nixlore.dev> <270504.rc1421676605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270504#discussion_r1426144772
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxtyping/default.nix b/pkgs/development/python-modules/jaxtyping/default.nix
> @@ -39,17 +49,23 @@ let
> [...]
>      doCheck = false;
>  
>      # Enable tests via passthru to avoid cyclic dependency with equinox.
>      passthru.tests = {
> -      check = self.overridePythonAttrs { doCheck = true; };
> +      check = self.overridePythonAttrs {
> +        # We disable tests because they complain about the version of typeguard being too new.
> +        doCheck = true;

My apologies. I had to explain it more.
No need to remove it, just change `doCheck = false`.
```suggestion
        doCheck = false;
```
