From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Enable `stdenv` customization through `(buildPython*.override { inherit stdenv; })`
Date: Wed, 22 Oct 2025 23:06:05 +0000
Message-ID: <271762.rc2453541274@nixpkgs.nixlore.dev>
In-Reply-To: <271762.patch.e05528c65f1c@nixpkgs.nixlore.dev>
References: <271762@nixpkgs.nixlore.dev> <271762.patch.e05528c65f1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271762#discussion_r2453541274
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

Re commit message:

> On Nixpkgs >= 25.11,
> warn about the use of buildPython\*'s deprecated argument `stdenv`.

That's not _quite_ right. The warning won't show up on 25.11+; it'll show up on 26.05+. But not until midway through the 26.05 unstable cycle, when 25.05 gets dropped and 25.11 gets marked as the oldest supported release.

That's because "oldest supported release" is technically unrelated to "what is the current unstable/release".

If we predicate the warning on `oldestSupportedReleaseIsAtLeast 2511` then 25.11 will never print the warning (intended).

---

I would rephrase to either:

> Once Nixpkgs 25.11 is the oldest supported release,

or

> On Nixpkgs >= 26.05,

The former is more accurate, if overly technical. The latter  is simpler, but could be slightly confusing during the initial part of the 26.05 cycle, when 25.05 is still the oldest supported release.
