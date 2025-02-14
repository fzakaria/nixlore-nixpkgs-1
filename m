From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-multiple-choice: add missing runtime dependencies
Date: Fri, 14 Feb 2025 15:05:45 +0000
Message-ID: <380878.rc1956293403@nixpkgs.nixlore.dev>
In-Reply-To: <380878.rc1950470175@nixpkgs.nixlore.dev>
References: <380878@nixpkgs.nixlore.dev> <380878.rc1950470175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380878#discussion_r1956293403
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-multiple-choice/package.nix b/pkgs/by-name/au/auto-multiple-choice/package.nix
> @@ -93,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: rec {
>        ]
>      }:"$out/share/perl5 \
>      --prefix XDG_DATA_DIRS : "$out/share:$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH" \
> -    --prefix PATH : "$out/bin" \
> +    --prefix PATH : "$out/bin:${ghostscript}/bin:${netpbm}/bin" \

I've first tried just putting ghostscript and netpbm in `buildInputs` (netpbm is already there actually) or `propagatedBuildInputs` but it didn't work.

E.g., with `nix run .#auto-multiple-choice`, I get `sh: line 1: ppmtoxpm: command not found`.

It seems to me that `buildInputs` is enough to get this dependency if you open a shell like this `nix-shell -p auto-multiple-choice` or like this `nix develop nixpkgs#auto-multiple-choice`, but not in all cases. Apparently, you also do not get the dependency if you install auto-multiple choice in your profile (e.g., like this `nix-env -f . -iA auto-multiple-choice`).

I think this is normal Nix behavior, and it is well-known that some programs need to be wrapped (including their PATH) or patched if they need some of their binary dependencies at runtime.
