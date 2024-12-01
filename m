From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceVarsWith: init
Date: Sun, 01 Dec 2024 16:37:25 +0000
Message-ID: <360771.rc1864948767@nixpkgs.nixlore.dev>
In-Reply-To: <360771.patch.4ce241c88276@nixpkgs.nixlore.dev>
References: <360771@nixpkgs.nixlore.dev> <360771.patch.4ce241c88276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360771#discussion_r1864948767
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

> “The patient says, "Doctor, it hurts when I do this."
> The doctor says, "Then don't do that!”
> ― Henny Youngman 

I have a perfect hatred of accidentally enabling stupid scenarios. With `drvAttrs` as currently specified, it's possible to turn off the `buildPhase` with `dontBuild = true` or by specifying another `buildPhase`, it's possible to turn off the `checkPhase` with `doCheck = false`, and it's possible to reshape the `src` from being `path`.

I fully admit: trying to prevent all of these might all be in the realm of trying to be an overeager doctor trying to prevents patient from doing silly things that hurt them.

The one that I think might be worth a `removeAttrs` or an assertion is `src`. Maybe even all the names in the attrset should be customized with some other mechanism (`name`, `buildPhase`, etc.)
