From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] devilutionx: modernize; move to by-name
Date: Sat, 26 Apr 2025 01:03:49 +0000
Message-ID: <401916.c2831699803@nixpkgs.nixlore.dev>
In-Reply-To: <401916@nixpkgs.nixlore.dev>
References: <401916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401916#issuecomment-2831699803
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Game launches, but I have no sound. Terminal outputs: `ERROR: Aulib::Stream::open (from SVidPlayBegin): Cannot open stream: null rwops.` Package in unstable working fine.

Turns out `SDL_audiolib` added nullpointer checks that prevent it from playing audio. Since that devilutionx is the only consumer I've just pinned it to the version before that (it's still newer than the one we had before). Intro sound now works for me.
