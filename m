From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nix: 2.18 -> 2.24
Date: Sat, 17 Aug 2024 23:47:03 +0000
Message-ID: <335342.rc1720854384@nixpkgs.nixlore.dev>
In-Reply-To: <335342.patch.be83fcde7dae@nixpkgs.nixlore.dev>
References: <335342@nixpkgs.nixlore.dev> <335342.patch.be83fcde7dae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335342#discussion_r1720854384
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
> @@ -277,6 +278,12 @@ self = stdenv.mkDerivation {
> [...]
>          touch $out
>        '';
> +
> +      /** Intended to test `lib`, but also a good smoke test for Nix */
> +      nixpkgs-lib = import ../../../../lib/tests/test-with-nix.nix {
> +        inherit lib pkgs;
> +        nix = self;
> +      };

See also this:

https://github.com/NixOS/nixpkgs/blob/2b875be1ab298154c70f066b6c5f30abf0369d7c/lib/tests/release.nix#L11-L17

I like that you can now test Nix with Nix against every Nix.
