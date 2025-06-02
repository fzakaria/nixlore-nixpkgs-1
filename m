From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchurl: add `unpacked` passthru
Date: Mon, 02 Jun 2025 22:49:20 +0000
Message-ID: <392938.rc2122290107@nixpkgs.nixlore.dev>
In-Reply-To: <392938.rc2121982904@nixpkgs.nixlore.dev>
References: <392938@nixpkgs.nixlore.dev> <392938.rc2121982904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392938#discussion_r2122290107
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
> @@ -273,6 +277,58 @@ stdenvNoCC.mkDerivation (
> [...]
> +        ```
> +      */
> +      unpacked =
> +        lib.warnOnInstantiate
> +          "Avoid using `(fetchurl {...}).unpacked` in derivations as it will push duplicate data to the store and any cache."
> +          (
> +            if srcOnly == null then
> +              null # early on bootstrap, not needed

I figured having `src ? unpacked` and `attrNames src` being consistent to be a good thing, but on a second thought we could instead either avoid adding `unpacked` or turning the `null` into a descriptive throw/raise
