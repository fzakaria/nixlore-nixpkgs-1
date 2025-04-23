From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] edopro: 40.1.4 -> 41.0.2
Date: Wed, 23 Apr 2025 17:48:16 +0000
Message-ID: <400930.c2825070708@nixpkgs.nixlore.dev>
In-Reply-To: <400930@nixpkgs.nixlore.dev>
References: <400930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400930#issuecomment-2825070708
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem!

So:

> Does `~/.local/share/edopro/repositories/delta-puppet/bin/libocgcore.so` look correct

New version, new repo: `~/.local/share/edopro/repositories/delta-bagooska` is where we need to look now, which is cloned from https://github.com/ProjectIgnis/DeltaBagooska. And unlike DeltaPuppetOfStrings, it doesn't have ocgcore libraries yet.

Presumably, new libraries only get uploaded there to override the bundled ocgcore from upstream's downloads. So we prolly *do* need to build *an* ocgcore library, to provide a base core in situations like this. We just can't build edopro with the assumption that it will *only* use that core, like we tried & failed to in the past, because eventually DeltaBagooska *will* have ocgcore libraries, and script updates *will* require a newer core. So we still wouldn't need to keep up with upstream's core updates, we just need to provide a base version and configure the game to check the repo for a newer version like it does right now.

I don't have a solution for that right now, but I'll play around abit. Marking this a draft, since without a core there's no singleplayer functionality.
