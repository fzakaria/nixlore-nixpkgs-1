From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linux-pam: 1.6.1 -> 1.7.1
Date: Wed, 30 Jul 2025 18:58:52 +0000
Message-ID: <418255.rc2243612339@nixpkgs.nixlore.dev>
In-Reply-To: <418255.rc2236538455@nixpkgs.nixlore.dev>
References: <418255@nixpkgs.nixlore.dev> <418255.rc2236538455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418255#discussion_r2243612339
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -255,6 +258,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      hash = "sha256-JBheazg1OFkx8vUl2l8+34BoEPVURBQJHxqntOBYB60=";
> +      includes = [ "src/nspawn/meson.build" ];
> +    })
> +    (fetchpatch {
> +      url = "https://github.com/systemd/systemd/commit/d95818f5221d9b9b19648cffa0cb2407f023b27e.patch";
> +      hash = "sha256-FTpWGec5ivlkyEEDMCPaLE+BH91e7JI0kH8pS88bBDY=";
> +      excludes = [ "test/fuzz/meson.build" ];
> +    })

thats not the issue. Even if things don't *work* they should still build. `systemd` is still required on musl, after all.
The patches exist and seem to work fine, so if the conclusion is not to wait then probably this is ready as-is.
