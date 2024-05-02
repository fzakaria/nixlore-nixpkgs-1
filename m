From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-utils: Ensure xdg-mime can find the mimeinfo DB
Date: Thu, 02 May 2024 21:37:20 +0000
Message-ID: <308333.rc1588441303@nixpkgs.nixlore.dev>
In-Reply-To: <308333.rc1588434594@nixpkgs.nixlore.dev>
References: <308333@nixpkgs.nixlore.dev> <308333.rc1588434594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308333#discussion_r1588441303
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
> @@ -121,6 +122,7 @@ let
>          "$KTRADER" = true;
>        };
>        prologue = "${writeText "xdg-mime-prologue" ''
> +        export XDG_DATA_DIRS="$XDG_DATA_DIRS''${XDG_DATA_DIRS:+:}${shared-mime-info}/share"

Nope, `${XDG_DATA_DIRS:+:}` [expands](https://www.gnu.org/software/bash/manual/html_node/Shell-Parameter-Expansion.html) to `:` if `XDG_DATA_DIR` is non-empty (and to the empty string otherwise)

All in all, this evaluates to:
- `$XDG_DATA_DIRS:${shared-mime-info}/share` if `XDG_DATA_DIR` is non-empty
- `${shared-mime-info}/share` (without a preceding `:`) otherwise
