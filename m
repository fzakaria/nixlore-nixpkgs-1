From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SDL_compat: use SDL3 through sdl2-compat
Date: Fri, 14 Mar 2025 17:21:14 +0000
Message-ID: <386495.c2725311919@nixpkgs.nixlore.dev>
In-Reply-To: <386495@nixpkgs.nixlore.dev>
References: <386495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386495#issuecomment-2725311919
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you might be right. But the goal is to create a drop-in replacement. if sdl2 has a passthrough that sdl2-compat does not have, things potentially break in build.

True, I was talking about proper fix, the exact steps to get there may be different. At the very least we should remove the propagated build inputs from the SDL3 so that new packages won't rely on it.

That being said, this is out of scope of this PR. SDL_compat needs to propagate X11 to not break packages depending on it but it doesn't matter if it's done here or in sdl2-compat. We may leave it as is and do the proper fixes in the follow ups.
