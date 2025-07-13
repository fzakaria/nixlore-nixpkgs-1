From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binaryninja-free: 5.0.7486 -> 5.0.7648
Date: Sun, 13 Jul 2025 10:30:56 +0000
Message-ID: <424453.c3066930137@nixpkgs.nixlore.dev>
In-Reply-To: <424453@nixpkgs.nixlore.dev>
References: <424453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424453#issuecomment-3066930137
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be very honest, I mostly based this on the fact that IDA Free also uses `requireFile`, however for IDA the free downloads aren't public anymore at all (so it actually is not *possible* to download the file automatically).

That said, the error message when evaluating does not make any mention of which license the Binary Ninja package is under (it lists it as `unknown` for whatever reason), so I don't think it would currently be possible for a user to accept the license in any meaningful way by just setting `NIXPKGS_ALLOW_UNFREE` or any of the other options:

Evaluation failure without `NIXPKGS_ALLOW_UNFREE`
```
error:
       … in the condition of the assert statement
         at /nix/store/cqkk0xgyq9sl8ms6r29qr0jk8058mi5i-source/lib/customisation.nix:419:9:
          418|       drvPath =
          419|         assert condition;
             |         ^
          420|         drv.drvPath;

       … while evaluating the attribute 'handled'
         at /nix/store/cqkk0xgyq9sl8ms6r29qr0jk8058mi5i-source/pkgs/stdenv/generic/check-meta.nix:653:9:
          652|         # or, alternatively, just output a warning message.
          653|         handled = (
             |         ^
          654|           if valid == "yes" then

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘binaryninja-free-5.0.7648’ in /nix/store/cqkk0xgyq9sl8ms6r29qr0jk8058mi5i-source/pkgs/by-name/bi/binaryninja-free/package.nix:93 has an unfree license (‘unknown’), refusing to evaluate.

       a) To temporarily allow unfree packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNFREE=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnfree = true; }
       in configuration.nix to override this.

       Alternatively you can configure a predicate to allow specific packages:
         { nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
             "binaryninja-free"
           ];
         }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnfree = true; }
       to ~/.config/nixpkgs/config.nix.
```
I'll try to figure out who the knowledgeable person on this is, because (if it is a possibility) I'd also prefer automated builds to work. Otherwise we'll probably have to resort to adding an overlay locally that "accepts" the license on behalf of the builder by replacing `requireFile` with `fetchurl` again.
