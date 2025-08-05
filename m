From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: don't use special treatment for more package sets
Date: Tue, 05 Aug 2025 20:01:30 +0000
Message-ID: <405039.rc2255224002@nixpkgs.nixlore.dev>
In-Reply-To: <405039.rc2251887743@nixpkgs.nixlore.dev>
References: <405039@nixpkgs.nixlore.dev> <405039.rc2251887743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405039#discussion_r2255224002
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -419,16 +417,8 @@ let
> [...]
> -        #rPackages = packagePlatforms pkgs.rPackages;
> +        # Fails CI in its current state
>          ocamlPackages = { };
> -        perlPackages = { };
> -
> -        darwin = packagePlatforms pkgs.darwin // {
> -          xcode = { };
> -        };

> Huh. Shouldn’t those be marked as `unfree`? Or does that filtering happen after this stage?

I'm not exactly sure - we either fully evaluate unfree packages or the filtering only happens in the "outpaths" step later on. The code in `release-outpaths.nix` is unclear at first glance - it has `allowUnfree = true;`, but also catches `"unfree"` in `handleEvalIssue`...

My concern here is not about an unfree package showing up here, but rather whether `darwin.xcode` is a thing on linux at all?
