From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql on darwin with tests enabled
Date: Sun, 12 Jan 2025 18:16:03 +0000
Message-ID: <371242.c2585856921@nixpkgs.nixlore.dev>
In-Reply-To: <371242@nixpkgs.nixlore.dev>
References: <371242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371242#issuecomment-2585856921
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So bisect leads me to fc9c33366b98237cc759cdd90ef6058f5a1cb9dd, ofc a merge of staging-next. Before that commit `postgresql-simple` for x86_64-darwin was still cached and afterwards it isn't. It fails with the same error mentioned above.

But.. when I try to build the commit where it was still passing on the community-builder with a trivial change (changed order of build inputs) I get the same build failure again.

Thus, the problem seems to be introduced by some external factor, indeed, not internal to nixpkgs.

> The builders have had some other changes though (macOS upgrades, using the Nix daemons to run builds, etc.)

Where can I track down which kind of changes were made to the hydra builders between 2024-11-25 (the last passing build) and 2024-12-23 (the merge of staging above)?

I assume the community builders would have gone through the same changes, but not necessarily at the same time.

The community builders are currently on macOS 15.2 (build 24C101). Of course.. this version was released on December 11th: https://support.apple.com/en-us/100100. So that fits right in.

The [changelog](https://support.apple.com/en-us/121839) for this version also lists at least 4 items related to "Kernel", 3 of them mentioning "memory"...

I found a comment about something very similar here: https://wsjtx.groups.io/g/main/message/52474. The timeline doesn't match up 100%, because that's from September, but:

> But then I found in Sonoma that even after changing kern.sysv.shmmax to 52428800, I was getting the shared memory error [...].
>
> I noticed that there was a difference in another variable, kern.sysv.shmall. This was set to 1024 on the Sonoma Mac I just did the fresh install on, but on the other Sonoma Mac where [it] works, it's 25600.
> 
> I therefore set the newly installed Sonoma Mac to this ( sudo sysctl -w kern.sysv.shmall=25600 ), in addition to making the kern.sysv.shmmax change. Now [it] runs fine on both of those Sonoma Macs.

This seems to be a problem with the configuration of both the hydra and the community builders.

I don't have a Mac myself, so I can't investigate / reproduce / fix it that way. If somebody could step up to investigate, that would be great.
