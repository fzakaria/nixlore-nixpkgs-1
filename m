From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: document upkeep process
Date: Mon, 15 Apr 2024 09:11:57 +0000
Message-ID: <298479.c2056328657@nixpkgs.nixlore.dev>
In-Reply-To: <298479@nixpkgs.nixlore.dev>
References: <298479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298479#issuecomment-2056328657
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for writing this up @superherointj, appreciated!
Apologies for not keeping up with nixpkgs stuff for this release, your help on that is also very much appreciated!

You're right that the intention originally was to remove k3s versions from the next version's release branch, but to leave all supported ones on unstable.

I do feel like deleting all but the newest version on unstable periodically would be really convenient for those of us who only use unstable, but I think we're stuck with following something like I wrote before if we want to allow people to follow k8s's upstream upgrade recommendations, and also stick to nixos stable releases.

I think leaving versions in unstable is also required for backporting patches to older versions while they're supported, i.e. so we can backport 1.28 patches to 23.11 for the month-or-so after 24.05 when it's still supported. I think that's also necessary if we want people to be able to follow upstream k8s's upgrade recommendations (1 version at a time, always using the latest patch version iiuc)

Based on the timeline in https://github.com/NixOS/nixpkgs/issues/303285, it does sound like we have time to sort this out though hopefully!

If we're following what I wrote before, the required next actions would be:

- [ ] Backport k3s 1.28 to release-23.11 (so people can upgrade safely from release-23.11 to 1.29 in release-24.05)
- [ ] As soon as release-24.05 branches off, delete all but k3s 1.29 from it
- [ ] Update the maintainer document a bit more to make this all clearer

Again, apologies for being busy and not putting as much attention into this as I should!

I can open a PR updating some of this documentation in the next couple days as a means to discuss it further, if that sounds good; I'm also happy to change my mind on any of this if we feel like taking some other approach is more pragmatic. The "trimming versions after we branch off" really is a tight timing window, and seems fraught, so I'd love an alternative to that :sweat_smile: 

What do y'all think?
Do the above steps make sense for this release still, or do we have a better option to pursue?
