From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Towards a conflict free python build-system
Date: Fri, 26 Jan 2024 14:20:04 +0000
Message-ID: <283695.c1912143438@nixpkgs.nixlore.dev>
In-Reply-To: <283695@nixpkgs.nixlore.dev>
References: <283695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283695#issuecomment-1912143438
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for writing this issue!

I think medium term, a separation between build- and runtime dependencies as outlined in https://github.com/NixOS/nixpkgs/pull/271597 could help solving this.

> The weird thing is that in all cases where I ran into this issue, there haven't actually been any dependency conflicts in the build output.

You might have checked, but just in case those were about setuptools specifically: `python-catch-conflicts-hook.sh` always adds `@setuptools@/site-packages` to `PYTHONPATH` before calling the `catch_conflicts` python script. So that one presumably counts, even though it doesn't need to be actual closure.
My guess why it adds setuptools at all, is that there's a "legacy" variant in  `../catch_conflicts/catch_conflicts_py2.py`, that is used for python < 3.10 which uses pkg_resources from setuptools, instead of importlib which is in the stdlib since python 3.1. The oldest python3 we currently ship seems to be 3.8, but there's still 2.7 as well :(

> Thinking about it, it seems like doing some reference scanning on $out to detect conflicts could be a better solution. What would be a good way to implement that?

I think it could be good enough to scan `$out/${python3.sitePackages}` for the derivation at hand and the same for all of it's `propagatedBuildInputs`, instead of `PYTHONPATH`? Both should result in a comparable amount of paths to scan. I'll give it a try later on - as sooften with nix it might not be as easy after all. :sweat_smile:

EDIT: draft for discussion in https://github.com/NixOS/nixpkgs/pull/284067
