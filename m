From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchurl: add `unpacked` passthru
Date: Mon, 02 Jun 2025 19:26:45 +0000
Message-ID: <392938.rc2121982904@nixpkgs.nixlore.dev>
In-Reply-To: <392938.patch.c903654ffade@nixpkgs.nixlore.dev>
References: <392938@nixpkgs.nixlore.dev> <392938.patch.c903654ffade@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392938#discussion_r2121982904
X-GitHub-Login: philiptaron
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

Huh, I would have expected this wouldn't have been added to the attrset in this case, rather than added with a null value.
