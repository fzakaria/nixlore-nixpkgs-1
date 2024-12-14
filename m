From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceVarsWith: init
Date: Sat, 14 Dec 2024 13:32:39 +0000
Message-ID: <360771.rc1885066875@nixpkgs.nixlore.dev>
In-Reply-To: <360771.rc1864948767@nixpkgs.nixlore.dev>
References: <360771@nixpkgs.nixlore.dev> <360771.rc1864948767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360771#discussion_r1885066875
X-GitHub-Login: wolfgangwalther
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

How do you like the current approach? It has everything: removeAttrs, asserts, order of attrsets changed ;)
