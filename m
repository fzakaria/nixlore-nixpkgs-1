From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: remove `stubdomains` #TODO note
Date: Fri, 20 Sep 2024 12:55:24 +0000
Message-ID: <343111.rc1768572061@nixpkgs.nixlore.dev>
In-Reply-To: <343111.patch.32b499ecab0f@nixpkgs.nixlore.dev>
References: <343111@nixpkgs.nixlore.dev> <343111.patch.32b499ecab0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343111#discussion_r1768572061
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/generic/default.nix b/pkgs/applications/virtualization/xen/generic/default.nix
> @@ -220,6 +235,56 @@ let
> [...]
> +    {
> +      gmp = extFile "gmp" ".tar.bz2";
> +      lwip = extFile "lwip" ".tar.gz";
> +      newlib = extFile "newlib" ".tar.gz";
> +      pciutils = extFile "pciutils" ".tar.bz2";
> +      polarssl = extFile "polarssl" "-gpl.tgz";
> +      tpm_emulator = extFile "tpm_emulator" ".tar.gz";
> +      zlib = extFile "zlib" ".tar.gz";

Do these absolutely need to be vendored? Obviously I don’t really know what’s going on here but I would much prefer to use the Nixpkgs versions of these if possible, especially if we’re having to patch their build systems again anyway. I guess we’re invoking their own Buildroot type thing to build their own Linux tree here? It’d be really nice if we could at least use our own `.src`s. Happy to hear an explanation of what’s going on here and why this is a dumb request though :)
