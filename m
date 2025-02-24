From: "DOD-101" <DOD-101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: biome
Date: Mon, 24 Feb 2025 21:03:39 +0000
Message-ID: <384795.c2679643134@nixpkgs.nixlore.dev>
In-Reply-To: <384795@nixpkgs.nixlore.dev>
References: <384795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384795#issuecomment-2679643134
X-GitHub-Login: DOD-101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent some time looking into this: 

It seems that the `cargo insta` snapshot tests fail only when `cargo test` is run with `--release` (as is the case when building for nixpkgs).

This behavior persists on the following branches / tags: 

- `main`

- `cli/v1.9.5-nightly.81fdedb`

- `cli/v1.9.4` (the current version used by nixpkgs) 


I'm not sure what to do about this. It might be a good idea to create an Issue upstream and/or to skip tests in the meantime. (not sure about that, though). 

Fair **Warning**: I might be missing something here. These are just my results pocking and prodding and at the upstream tests and the nixpkgs code. (for about 1-2h)

Hopefully this helps.
