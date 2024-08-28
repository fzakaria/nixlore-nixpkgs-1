From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Wed, 28 Aug 2024 09:55:51 +0000
Message-ID: <331011.rc1734366658@nixpkgs.nixlore.dev>
In-Reply-To: <331011.patch.2ca29c56efb8@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.patch.2ca29c56efb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1734366658
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/generic.nix b/pkgs/development/compilers/zig/generic.nix
> @@ -1,91 +1,140 @@
> [...]
> +
> +    # Zig's build looks at /usr/bin/env to find dynamic linking info. This doesn't
> +    # work in Nix's sandbox. Use env from our coreutils instead.
> +    postPatch =
> +      if lib.versionAtLeast finalAttrs.version "0.12" then
> +        ''
> +          substituteInPlace lib/std/zig/system.zig \
> +            --replace "/usr/bin/env" "${coreutils}/bin/env"

This should use --replace-fail
