From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Enable `stdenv` customization through `(buildPython*.override { inherit stdenv; })`
Date: Wed, 22 Oct 2025 23:24:59 +0000
Message-ID: <271762.rc2453565939@nixpkgs.nixlore.dev>
In-Reply-To: <271762.rc2453541274@nixpkgs.nixlore.dev>
References: <271762@nixpkgs.nixlore.dev> <271762.rc2453541274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271762#discussion_r2453565939
X-GitHub-Login: ShamrockLee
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

> That's not _quite_ right.

Oops!

> I would rephrase to either:
> 
> > Once Nixpkgs 25.11 is the oldest supported release,
> 
> or
> 
> > On Nixpkgs >= 26.05,
> 
> The former is more accurate, if overly technical. The latter is simpler, but could be slightly confusing during the initial part of the 26.05 cycle, when 25.05 is still the oldest supported release.

IIRC, we used to call it "After Nixpkgs 25.11 branch-off". Is it suitable here?
