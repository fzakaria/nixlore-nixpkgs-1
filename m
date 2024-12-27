From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave: Do not --enable-link-all-dependencies on Darwin
Date: Fri, 27 Dec 2024 20:33:08 +0000
Message-ID: <368376.r2524368423@nixpkgs.nixlore.dev>
In-Reply-To: <368376@nixpkgs.nixlore.dev>
References: <368376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368376#pullrequestreview-2524368423
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this change looks good but the title and commit message need to match -- perhaps:
```
octave: remove --enable-link-all-dependencies

darwin set --enable-link-all-dependencies which was the default for
homebrew and octave for a little bit but both reverted the change a
a couple of years ago:

https://github.com/Homebrew/homebrew-core/commit/a01651b19e4babace008b7dd94899807f1818116
https://github.com/gnu-octave/octave/commit/d4479bd8aef35911e07851ef3aee89ef3954604b
```
or something.

note: https://github.com/NixOS/nixpkgs/issues/368187#issuecomment-2563601215 has a bunch of references to when `--enable-link-all-dependencies` was removed in home-brew and disabled by default on octave.

I built this on aarch64-darwin and enabled tests and results were identical to that of x64 linux.

[edit] NOTE: I'm building on darwin with this change https://github.com/NixOS/nixpkgs/pull/367594 which is required since https://github.com/NixOS/nixpkgs/pull/357259 broke arpack on darwin
