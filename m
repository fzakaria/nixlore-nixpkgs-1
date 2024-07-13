From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cdemu Fails to Run Due to ImportError
Date: Sat, 13 Jul 2024 08:58:36 +0000
Message-ID: <325191.c2226828305@nixpkgs.nixlore.dev>
In-Reply-To: <325191@nixpkgs.nixlore.dev>
References: <325191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325191#issuecomment-2226828305
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > ```
> > >  - host os: `Linux 6.6.30-rt30, NixOS, 24.05 (Uakari), 24.05.20240507.b211b39`
> > > ```
> > 
> > 
> > I can't reproduce this issue on `release-24.05` or `unstable`. It looks like you may be running an outdated version.
> 
> Excuse me, an outdated version of what? I'm running the most recent stable, and acquired `cdemu` from that channel.

Of `nixpkgs`. Are you really sure? I'm having doubts, given that:

- Your timestamp says `20240507` ....
- .... which incidentally is 8 days before the conclusion of the linked PR, which fixed an issue with the **exact same error message**, as you're describing
- .... and the commit hash links to this one https://github.com/NixOS/nixpkgs/commit/b211b39

IDK ... can you reproduce it in a fresh vm or something?

**EDIT**

You'll want to make sure that you are at least on https://github.com/NixOS/nixpkgs/commit/304f2767fab5ab26c0e7b3d17106d9a2cda73c65
from https://github.com/NixOS/nixpkgs/issues/311690 and https://github.com/NixOS/nixpkgs/pull/311959

You should be able to verify this by checking the version of you `cdemu-daemon`:

```console
$ readlink -f $(which cdemu-daemon)
/nix/store/kf36zla942vx6qh861kzkw3w4kp5di8f-cdemu-daemon-3.2.6/bin/cdemu-daemon
```

It should be `3.2.6`
