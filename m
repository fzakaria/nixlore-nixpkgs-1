From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] edopro: 40.1.4 -> 41.0.2
Date: Wed, 23 Apr 2025 06:15:55 +0000
Message-ID: <400930.c2823180516@nixpkgs.nixlore.dev>
In-Reply-To: <400930@nixpkgs.nixlore.dev>
References: <400930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400930#issuecomment-2823180516
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Remember what we talked about before? The reason that engine isn't versioned is because its an unstable rolling release.

IIRC that was about ocgcore getting bundled, which this isn't touching. This is unlocking the pinning of the irrlicht rendering engine from a fixed 2yo Git revision to "whatever is the latest commit when an edopro update is found".

- New edopro version doesn't compile against the 2yo irrlicht pin, so an update of it is needed
- The update script fetched the latest irrlicht rev, but then overrode it with a pin, so it would never get updated automatically
- Irrlicht updates only get applied [when a new edopro tag is found](https://github.com/NixOS/nixpkgs/blob/28518ea0faf270444791805900b41c0dcf6ef9cc/pkgs/by-name/ed/edopro/update.py#L42-L44) anyway, so unpinning this shouldn't apply any incompatible updates to older versions

Or am I misremembering things?

> The next time you update this package it won't compile because the engine will be outdated.

The time I tried to update the package, it wouldn't compile because irrlicht was outdated.

> Was there a pr that went through with me getting pinged?

AFAIK, the only meaningful change was https://github.com/NixOS/nixpkgs/commit/c868f57c9a71dea5bb905aacff9772622f5c0568. But that happened in a PR to staging, and gets more-or-less reverted in this PR.

> Okay I built it in x64 and it does compile, but theres no core?

I only have aarch64 hardware left right now, for which there is no core available anyway, so unable to test this part. Assuming you waited abit to make sure the core doesn't just get loaded late (always took afew secs or so on my machine):

- Does the same happen with the currently-packaged version, or is this exclusive to the bump suggested here?
- Did the repository get fetched properly at runtime (check repositories top in the top-left)? if not, close the game, delete `~/.local/share/edopro/repositories`, restart, and don't do *anything* until everything in that menu is listed as 100% complete.
  There's a pop-up that you may get suggesting to switch into a Wayland mode if you're running it on Wayland, accepting this *will* interrupt any downloads and restart the game, require the above steps to fix (ran into that one afew times...).
- If none of this solves it: Does `~/.local/share/edopro/repositories/delta-puppet/bin/libocgcore.so` look correct (`file`, `ldd`, ...)? You may need to attempt to load it via another / a custom application to see any loader issues from it, edopro might not forward that information.
