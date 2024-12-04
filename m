From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: `runPhase` returns status
Date: Wed, 04 Dec 2024 19:09:32 +0000
Message-ID: <330751.c2518339125@nixpkgs.nixlore.dev>
In-Reply-To: <330751@nixpkgs.nixlore.dev>
References: <330751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330751#issuecomment-2518339125
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @mweinelt. That's definitely the right call for the present.

Right now (immediately after the 24.05 release) is the right time to consider taking breaking changes to the stdenv, in my view, should we get the nixpkgs tree in shape for them. So I'd like to consider taking this change as first proposed, then rooting out `set +e` in nixpkgs. Open to feedback about how that's the wrong approach, but that's my inclination.

My reason for doing so is the same as @wolfgangwalther: too many suppressed errors.
