From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Thu, 29 Aug 2024 02:01:44 +0000
Message-ID: <331011.rc1735472692@nixpkgs.nixlore.dev>
In-Reply-To: <331011.rc1734366658@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.rc1734366658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1735472692
X-GitHub-Login: RossComputerGuy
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

Done
