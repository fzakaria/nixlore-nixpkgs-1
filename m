From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk: replace jdk23 with jdk24
Date: Thu, 27 Mar 2025 08:42:38 +0000
Message-ID: <391811.c2757203070@nixpkgs.nixlore.dev>
In-Reply-To: <391811@nixpkgs.nixlore.dev>
References: <391811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391811#issuecomment-2757203070
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't expect support on these JDKs in stable Nix releases

(we don't really have a mechanism for removing packages 'just before we branch off the next stable', AFAIK)

> > TBH, I think it's kind of what a project signs up for by relying on a non-LTS Java version.
> 
> A project using a non-LTS version signs up for that version no longer being maintained after the next version releases, but not it being deleted. Most other mechanisms for installing/managing JDKs leave the old versions accessible for some period of time. The "functional" nature of Nix and Nixpkgs aggravates this problem. With "imperative" install tools, once installed a package remains, but if I declare I am using particular JDK and Gradle versions in my nix configuration and they are removed it breaks my package.
> 
> @emilazy points out that a flake can reference current and old versions of NIxpkgs

That's indeed what I'd recommend (and also works for non-flake builds).

> this won't work for packages in Nixpkgs itself

This would mean the package is temporarily broken when nixpkgs has moved to jdk24 while the package hasn't been adapted to jdk24 yet. Users that rely on the package have the options to either pick the package from a nixpkgs commit where it still worked, or help update it to work with jdk24. That seems reasonable on `unstable`.

> I guess what I'm asking for is for the most recent **two** JDKs to be maintained in `unstable` with no non-LTS JDKs maintained in stable releases. Deleting 23 in the same PR that adds 24 doesn't allow for this.

AFAICT we currently carry: jdks 8, 11, 17, 21 (all LTS) and 23 (latest). For all of these, we carry both 'full' and headless variants, and both variants that are source-built and created from binary releases, and all 4 combinations of linux/darwin and x86_64/aarch64. I'm reluctantly [proposing](#368598) to also carry an early access build (only non-headless from binary), but I do feel this is already quite many.

Packages requiring non-LTS latest releases should be fairly rare, and them breaking between non-LTS releases should be fairly rare (and temporary if it happens), so my impression is carrying two latest non-LTS builds is not worth it.

> But I realize the Nix Java team is understaffed so maybe I am being unrealistic.

It's not only a problem of being understaffed: the JDK is a pretty huge piece of software, so building it from source puts load on the CI machines, and the built packages on our binary cache.

> This will be my last comment about this issue on this PR, but I will continue to politely advocate for this elsewhere and as I learn more, I may be able to help with some updates to JDKs.

I'm sorry if I came across as 'filibustering', that was not my intention. The above is just my opinion, though, I'm no authority here. If you could split this PR so that it adds 24 without removing 23 I can imagine that'd be welcome (but it'd still need to fix the manpage symlink issue and potentially moving to by-name)
