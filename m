From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Wed, 03 Jul 2024 13:00:42 +0000
Message-ID: <307880.c2206024036@nixpkgs.nixlore.dev>
In-Reply-To: <307880@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#issuecomment-2206024036
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirmed after the AvailabilityVersions changes that git and SDL2 both build. They check for deprecation macros to determine SDK version, which causes them to infer the wrong version when those macros exist but are defined to nothing. Arguably, they shouldn’t be checking in that way, but the changes allow them to work.

There are a handful of known issues with the code itself, but I don’t want to block any longer on reviewing the nix stuff.
* ~~Some programs (like `strip`) write to `/tmp`. These should be fixed not to do that;~~
* ~~ld64 crashes sometimes on x86_64-darwin. Unfortunately, it does not happen reliably, so it’s hard to reproduce. I will be continuing to investigate.~~
