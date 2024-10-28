From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: validate system.stateVersion
Date: Mon, 28 Oct 2024 22:19:17 +0000
Message-ID: <351158.rc1819843673@nixpkgs.nixlore.dev>
In-Reply-To: <351158.rc1818112850@nixpkgs.nixlore.dev>
References: <351158@nixpkgs.nixlore.dev> <351158.rc1818112850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351158#discussion_r1819843673
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
> @@ -44,6 +44,49 @@ let
> [...]
> +
> +      validMinorVersions =
> +        if patternIndex == 0
> +        then []
> +        else (lib.elemAt versionPatterns (patternIndex - 1)).minor;
> +
> +      correctMinorVersion = lib.elem minorVersion validMinorVersions;
> +      notNewerThanNixpkgs = lib.versionAtLeast trivial.release version;

As [previously mentioned](https://github.com/NixOS/nixpkgs/pull/317858#issuecomment-2303087830), there is a `stateVersion` even in [the NixOS infrastructure](https://github.com/NixOS/infra/blob/c8b2e1baf8a562bef4e103ba33ad28c5226e774b/build/haumea/default.nix#L52) using a value from before the option was introduced, so I can't omit it.

As for the `.version` log, that's a good point. I've been mostly going off of https://channels.nixos.org/ for the authoritative list of "real" versions. But that might be unfair to unstable users, if their config was generated while `.version` didn't refer to a channel version.

There are some very early versions with most likely zero instances in the wild, going back to 0.5 in 2004, in that history, but I'll include all of the ones following the YY.MM format (starting at 13.07), if it means we don't have to discuss which of them are "real enough". It'll still benefit users going forward, even if it might be overly-permissive for some (long) past releases. Please leave a thumbs-up or reply if you think we should just include *all of them (YY.MM)*.
