From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: add x32 subarchitecture for x86_64-linux
Date: Sat, 20 Jul 2024 20:10:41 +0000
Message-ID: <328734.c2241281911@nixpkgs.nixlore.dev>
In-Reply-To: <328734@nixpkgs.nixlore.dev>
References: <328734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328734#issuecomment-2241281911
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My impression is that x32 never really got off the ground. There is [extensive upstream discussion from 2018](https://lore.kernel.org/lkml/CALCETrXoRAibsbWa9nfbDrt0iEuebMnCMhSFg-d9W-J2g8mDjw@mail.gmail.com/) about whether to deprecate it that I haven’t read more than one email of, although Wikipedia also reports that it [gained support for shadow stacks this year](https://lwn.net/Articles/973687/).

In light of that, my main question is whether there are any potential security risks associated with enabling this. It exposes a new kernel ABI surface to potentially‐malicious programs; given that the x32 syscall layer is most likely unused and neglected enough that it doesn’t have the kind of maintainer attention required to sniff out and fix vulnerabilities, the question I have is whether it’s complex enough that we should expect such vulnerabilities to likely exist?

Implementing a bootloader‐level opt‐in toggle like Debian may be a way to resolve these concerns and provide x32 support for people to experiment with, without putting the vast majority of users at any additional risk.
