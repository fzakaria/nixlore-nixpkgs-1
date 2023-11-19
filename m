From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv Rust fixes
Date: Sun, 19 Nov 2023 04:34:23 +0000
Message-ID: <268168.rc1398321221@nixpkgs.nixlore.dev>
In-Reply-To: <268168.patch.886c89287f6a@nixpkgs.nixlore.dev>
References: <268168@nixpkgs.nixlore.dev> <268168.patch.886c89287f6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268168#discussion_r1398321221
X-GitHub-Login: ghost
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

```suggestion
        } // (args.rust or {});
```

Otherwise people have no way to override any of this stuff without editing this file.

Previously `// args` was the last thing in the `//`-chain, which provided an escape hatch.
