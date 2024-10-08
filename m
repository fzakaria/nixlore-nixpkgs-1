From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanata: add missing darwin dependencies
Date: Tue, 08 Oct 2024 21:49:29 +0000
Message-ID: <334243.c2400882788@nixpkgs.nixlore.dev>
In-Reply-To: <334243@nixpkgs.nixlore.dev>
References: <334243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334243#issuecomment-2400882788
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a working build using an override of the `sw_vers` output over the SDK rewrite branch. At this point, is it worth waiting for that rewrite to get merged or is that far enough out that I should try overriding the SDK in the current paradigm?

It’s going to be in the next `staging-next` cycle, hopefully within a few days. It should be in `master` within a few weeks, before the 24.11 release. I wouldn’t bother backporting things to the old paradigm.

It would be good for us to make a stub `darwin.sw_vers` package that just prints out `$MACOSX_DEPLOYMENT_TARGET` for situations like this, if you wanted to generalize the work a bit for future packagers.
