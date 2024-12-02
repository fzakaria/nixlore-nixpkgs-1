From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: do not leak cc.lib
Date: Mon, 02 Dec 2024 15:32:08 +0000
Message-ID: <333575.rc1866064149@nixpkgs.nixlore.dev>
In-Reply-To: <333575.patch.bedf918cc56f@nixpkgs.nixlore.dev>
References: <333575@nixpkgs.nixlore.dev> <333575.patch.bedf918cc56f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333575#discussion_r1866064149
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -125,6 +123,11 @@ let
>      && gccForLibs != null;
>    gccForLibs_solib = getLib gccForLibs
>      + optionalString (targetPlatform != hostPlatform) "/${targetPlatform.config}";
> +  cc_solib =
> +    if useGccForLibs then
> +      gccForLibs_solib
> +    else
> +      getLib cc + optionalString (targetPlatform != hostPlatform) "/${targetPlatform.config}";

Let's pick this up again, before nvcc begins to lag behind gcc releases again.

What happens here is that previously in the `useGccForLibs` branch there would be places where the wrapper references `gccForLbis_solib` and places where it references `cc.lib` via `cc_solib`.

This diff makes it so `useGccForLibs` changes the meaning of `cc_solib`: it is now the one lib that is propagated into the output.
