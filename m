From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: comby fails to build for aarch64-darwin on 24.11
Date: Tue, 26 Nov 2024 06:52:37 +0000
Message-ID: <359193.c2499801868@nixpkgs.nixlore.dev>
In-Reply-To: <359193@nixpkgs.nixlore.dev>
References: <359193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359193#issuecomment-2499801868
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > this is a bug in [mirage/mirage-crypto#216](https://github.com/mirage/mirage-crypto/issues/216). they use a counter that increments at 24mhz and expect a new value every call.
> 
> I see...it seems specific to Darwin though? This builds fine on `aarch64-linux`.

AFAIK they both have the issue. apparently the m3 will have a 1GHZ counter. it's possible for the build to succeed by running it a few times. it succeeds on my m2 aarch64-darwin some times. it should probably be marked as broken unless upstream decides it is not an issue for their crypto library.
