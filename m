From: "tstack" <tstack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lnav: 0.11.2 -> 0.12.1
Date: Sat, 20 Apr 2024 14:08:32 +0000
Message-ID: <304752.c2067685361@nixpkgs.nixlore.dev>
In-Reply-To: <304752@nixpkgs.nixlore.dev>
References: <304752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304752#issuecomment-2067685361
X-GitHub-Login: tstack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you add a dependency on rust/cargo.  The 0.12.1 version adds support for [PRQL](https://prql-lang.org), which is implemented in rust.

It seems like the darwin version is pretty recent, so I don't know why `ptsname_r` is not found.  I think `_GNU_SOURCE` might be needed for it to be available and that is done in the configure script:

https://github.com/tstack/lnav/blob/4c3c958ab136136c5a1b626410486bc9dd1c29be/configure.ac#L33

Is it possible to run the `make` with `V=1`, so that the build commands are written out fully instead of the abbreviated `CXX <filename>`.
