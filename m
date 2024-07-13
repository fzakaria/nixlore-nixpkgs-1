From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Prevent some rebuilds for future Nix reformats
Date: Sat, 13 Jul 2024 23:28:55 +0000
Message-ID: <326430.rc1676972957@nixpkgs.nixlore.dev>
In-Reply-To: <326430.patch.7cb66fd5791a@nixpkgs.nixlore.dev>
References: <326430@nixpkgs.nixlore.dev> <326430.patch.7cb66fd5791a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326430#discussion_r1676972957
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/make-binary-wrapper/default.nix b/pkgs/test/make-binary-wrapper/default.nix
> @@ -15,16 +15,25 @@ let
> [...]
> +    source=${lib.fileset.toSource {
> +      root = ./.;
> +      fileset = lib.fileset.unions [
> +        (./. + "/${testname}.cmdline")
> +        (./. + "/${testname}.c")
> +        (lib.fileset.maybeMissing (./. + "/${testname}.env"))
> +      ];
> +    }}

This would be clearer if extracted to another binding.
