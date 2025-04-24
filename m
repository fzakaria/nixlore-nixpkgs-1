From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] edopro: 40.1.4 -> 41.0.2
Date: Thu, 24 Apr 2025 20:13:56 +0000
Message-ID: <400930.c2828751269@nixpkgs.nixlore.dev>
In-Reply-To: <400930@nixpkgs.nixlore.dev>
References: <400930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400930#issuecomment-2828751269
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Does `~/.local/share/edopro/repositories/delta-puppet/bin/libocgcore.so` look correct
> 
> New version, new repo: `~/.local/share/edopro/repositories/delta-bagooska` is where we need to look now

The new version wouldn't actually clone `delta-bagooska` unless you deleted `~/.local/share/edopro`: `~/.local/share/edopro/config/configs.json` contains some config data that gets loaded at runtime (script repo to clone, servers to connect to, etc). I adjusted the launcher to always copy that from the assets download, so it always matches the version we're running.

Maybe this should be done for some of the other files as well, like the `cacert.pem` and `scripts`, with an option to disable this behaviour via an envvar to allow for local development of scripts and the likes? The delta repos only seem to have scripts for cards added after the corresponding release, so I expect this to be missing abunch of cards now - any card added after 40.1.4 - unless we also copy `scripts` from `assets`.

This might need a deeper look into how we should handle this.

---

> I like this, as I understand we packaged a fallback core but we still allow for downloaded cores?

Correct. There is no upstream option for this exact use case (load base ocgcore from a specific location, without disabling loading of updated cores from repo downloads), so I had to patch the location where the base ocgcore is looked up.

> In case wouldn't we still require lua in edopro?

Yes, ocgcore still needs Lua. The latest version (which the submodule from edopro points at) [builds its own Lua from a submodule](https://github.com/edo9300/ygopro-core/commit/243ca65c16033c5579fba84616593534a4d6253a). We can tell it to build against our Lua again (`lua5_4` now). Our patch for linking against it would likely still be necessary though, so I'll look into submitting that upstream.

> - What happens if all we have is an outdated arm version and it downloads a new x86 version?

The script repo will have multiple ocgcore builds for different platforms. edopro version 41 added support for aarch64-linux, so I would expect them to have adjusted the corresponding code to load the correct ocgcore builds. Once one gets pushed to the repo, I can let you know if it loads on my end.

Otherwise, loading the new core would just fail, and it would stick with the base core it has already loaded. If it hasn't loaded a base ocgcore yet, then it will continue with no core loaded. This is the current behaviour on aarch64-linux, since the version on master didn't yet have aarch64-linux builds in its update downloads.

> - What happens if theres an incorrect fallback?

If the base ocgcore is wrong, it should just fail to load. But the core is built from the ocgcore commit that the corresponding edopro tag points to in its submodule - if that's completely invalid for the built edopro version, to the point where it refuses to be loaded (excluding linking errors, which are prolly to be fixed on our end first), then that's prolly worth reporting upstream.

---

I haven't been able to actually test if the core actually works yet, I've only checked via `strace` that it's getting loaded & an updated core is getting looked up. Maybe you can give this a go?

I'm currently recovering from a surgery, so expect further work from me on this to take abit.
