From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inochi-creator: init at 0.8.4, inochi-session: init at 0.8.3
Date: Wed, 21 Feb 2024 23:13:41 +0000
Message-ID: <288841.c1958284107@nixpkgs.nixlore.dev>
In-Reply-To: <288841@nixpkgs.nixlore.dev>
References: <288841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288841#issuecomment-1958284107
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Woah great job on this! I was thinking of implementing something similar to this down the track; some of these D programs require great quantities of dub packages which makes them very difficult to package. Thanks a ton for putting this effort in. 😃
> 
> Down in `buildDubPackage` I think you should specify the compiler to use with `--compiler` when you call `dub build` just to be more explicit. Also remove the excessive use of pname for reasons stated in #277994.

What would you say, should we use string literals for specifying the compiler?
Or should we try to do something only using the derivation supplied in the `compiler` attribute?
(something like `--compiler=${lib.getExe compiler}`)
(some D compilers don't have their `meta.mainProgram` set, but that's an easy fix)

The latter one is a bit easier to implement, IMO.

About the `pname`s (if we're talking about the ones in `generic.nix`):
that can't really be done better, as that's a generic builder, where we don't know the `pname` ahead of time.
