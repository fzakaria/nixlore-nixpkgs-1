From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add getFirstOutput
Date: Sat, 20 Jul 2024 23:34:00 +0000
Message-ID: <327114.rc1685551591@nixpkgs.nixlore.dev>
In-Reply-To: <327114.rc1685533929@nixpkgs.nixlore.dev>
References: <327114@nixpkgs.nixlore.dev> <327114.rc1685533929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327114#discussion_r1685551591
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1798,6 +1799,51 @@ rec {
> [...]
> +    ```nix
> +    getFirstOutput [ "include" "dev" ] pkgs.openssl
> +    => "/nix/store/00000000000000000000000000000000-openssl-1.0.1r-dev"
> +    ```
> +
> +    :::
> +  */
> +  getFirstOutput =

I think that the facts that a `pkg` default that doesn’t match the `lib.getOutput` behaviour of checking `out` first seems like a potential footgun, and that `lib.findFirst` dovetails nicely with that default, make me lean towards including it here. But I’m surprised that there’s only one package without an `out` at all!
