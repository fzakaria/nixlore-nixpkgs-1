From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Enable `stdenv` customization through `(buildPython*.override { inherit stdenv; })`
Date: Wed, 22 Oct 2025 23:45:16 +0000
Message-ID: <271762.rc2453592387@nixpkgs.nixlore.dev>
In-Reply-To: <271762.rc2453541274@nixpkgs.nixlore.dev>
References: <271762@nixpkgs.nixlore.dev> <271762.rc2453541274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271762#discussion_r2453592387
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -45,21 +45,44 @@ let
> [...]
>      };
>  
> +  overrideStdenvCompat =
> +    f:
> +    lib.setFunctionArgs (
> +      args:
> +      if args ? stdenv then
> +        lib.warnIf (lib.oldestSupportedReleaseIsAtLeast 2511) ''

> IIRC, we used to call it "After Nixpkgs 25.11 branch-off". Is it suitable here?

That's accurate enough, with the same caveats as "on nixpkgs >= 26.05".

The oldest supported release doesn't change _immediately_ after branch off because there is a grace period where we have three supported releases (unstable 26.05, beta 25.11, & deprecated 25.05).

But it's up to you how in-depth you want your commit message to be. I would sign off either.
