From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.jaxtyping: 0.2.23 -> 0.2.24
Date: Sun, 10 Dec 2023 03:13:32 +0000
Message-ID: <270504.rc1421676605@nixpkgs.nixlore.dev>
In-Reply-To: <270504.patch.0e5da7422f0c@nixpkgs.nixlore.dev>
References: <270504@nixpkgs.nixlore.dev> <270504.patch.0e5da7422f0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270504#discussion_r1421676605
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

`doCheck = false`?
