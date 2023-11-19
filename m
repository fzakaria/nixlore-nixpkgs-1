From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv Rust fixes
Date: Sun, 19 Nov 2023 09:34:34 +0000
Message-ID: <268168.rc1398364387@nixpkgs.nixlore.dev>
In-Reply-To: <268168.rc1398321221@nixpkgs.nixlore.dev>
References: <268168@nixpkgs.nixlore.dev> <268168.rc1398321221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268168#discussion_r1398364387
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -356,7 +266,97 @@ rec {
> [...]
> +            lib.strings.replaceStrings ["-"] ["_"]
> +              (lib.strings.toUpper final.rust.cargoShortTarget);
> +
> +          # True if the target is no_std
> +          # https://github.com/rust-lang/rust/blob/2e44c17c12cec45b6a682b1e53a04ac5b5fcc9d2/src/bootstrap/config.rs#L415-L421
> +          isNoStdTarget =
> +            builtins.any (t: lib.hasInfix t final.rust.rustcTarget) ["-none" "nvptx" "switch" "-uefi"];
> +        };

I'm also not confident that this needs to be supported, at least not right now.  It was never supported when these were in rust.lib, except by using an overlay, which you could also use in this situation.  It would be a bit ugly, but making workarounds for things be ugly when they're fixable bugs in the underlying code is not the worst thing, because it encourages fixing the thing rather than working around it.
