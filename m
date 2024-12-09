From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceVarsWith: init
Date: Mon, 09 Dec 2024 17:57:31 +0000
Message-ID: <360771.rc1876443700@nixpkgs.nixlore.dev>
In-Reply-To: <360771.rc1864948767@nixpkgs.nixlore.dev>
References: <360771@nixpkgs.nixlore.dev> <360771.rc1864948767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360771#discussion_r1876443700
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/replace-vars/default.nix b/pkgs/build-support/replace-vars/default.nix
> @@ -52,35 +54,50 @@ let
> [...]
> +          grep -Poe ${regex} "$out"
> +          echo Use the more precise '`substitute`' function if this check is in error.
> +          exit 1
> +        fi
> +        runHook postCheck
> +      '';
> +  }
> +  // drvAttrs

Yeah. I'm pretty amenable to that, combined with judicious `lib.assert` for attempts to provide a `buildPhase`, `checkPhase`, etc.
