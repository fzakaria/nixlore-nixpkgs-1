From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 27 Dec 2024 14:26:40 +0000
Message-ID: <365057.c2563752131@nixpkgs.nixlore.dev>
In-Reply-To: <365057@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#issuecomment-2563752131
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have to agree, it seems to me that we are replacing an ad hoc system with a better, but still ad hoc system that, however, is more difficult to test. The `use*` flags as ugly as they may be just add another way of bootstrapping the package set (per supported local/crossSystem combination). It has other problems of course, especially when we have a lot of such flags. What the necessity of the `toolchain` argument implies, is that you can't (yet) arbitrarily combine pieces of a toolchain. I would question whether even our own wrapper code is free of such assumptions.

What concerns me about the proposal presented here is that it doesn't achieve a clear separation between the parts it introduces:

- `toolchain` overlaps with everything else, but can't be reduced to a shorthand for other flags. It implies `linker`, `cc`, `bintools`, but other code still will have to check `toolchain`. This is problematic and will invite expressions to check the incorrect value because in normally cases they are associated with each other.
- `bintools` overlaps with `linker`. I appreciated this is future work, but then I'd at least enforce that the behavior matches the prescription, i.e. if we have conflicting `bintools` and `linker`, I'd fail for now.

> If it represents things like use of libunwind, those should also be split up into their own fields.

I think another problem of our current approach with `elaborate` is that in principle every field can be set manually and be computed. Some fields should probably always be computed because they are a *property* of the platform or a property of the combination of platform and toolchain, so it would just not work to specify this manually. This is stuff like exceptions, runtime libs, libunwind etc. typically.

It doesn't make sense to remove such properties from the platform set necessarily because a) it's best that they are managed in a central place so expressions don't need to duplicate the logic and b) what may be computed for some platforms is configurable for others [citation needed] or may become configurable later [citation needed].
