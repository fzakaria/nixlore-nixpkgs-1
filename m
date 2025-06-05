From: "thkoch2001" <thkoch2001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: borgbackup 2.x beta
Date: Thu, 05 Jun 2025 12:42:57 +0000
Message-ID: <414164.c2944109650@nixpkgs.nixlore.dev>
In-Reply-To: <414164@nixpkgs.nixlore.dev>
References: <414164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414164#issuecomment-2944109650
X-GitHub-Login: thkoch2001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to "package" it locally by copying the borg_1 package.nix, adapting `version` and `hash` and adding the file via `(callPackage ./borg2.nix {})`.

However borgbackup_2 adds two new python libraries, "borgstore" and "borghash" that I'd also need to "package" somehow.

So I gave up and did some more research:

- When I started using borg two years ago I was mislead by the "beta" label and thought it'd be an acceptable risk to start with version 2. Now it's two years later and borg 2 is still beta and there is a clear statement that there could still be breaking changes between beta releases. - In my understanding beta is something that is pretty much ready and out there for people to try it before it becomes the new stable version.
- Borgbackup has only one active contributor at the moment.
- Borgbackup is written in Python.

I discovered https://github.com/rustic-rs/rustic

- A compatible rewrite of [restic](https://restic.net/) (Go) in rust
- Also only one active contributor, but has restic as fallback
- packaged in nixpkgs
- strongly typed language
- not yet a 1.0 version but [considered usable for interactive use](https://github.com/rustic-rs/rustic/issues/110)

I retract my package request and apologize for the noise. However you might want to keep this issue open for reference for others like me?
