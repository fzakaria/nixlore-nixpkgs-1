From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release: build insecure packages
Date: Fri, 29 Aug 2025 23:58:29 +0000
Message-ID: <351429.c3238731089@nixpkgs.nixlore.dev>
In-Reply-To: <351429@nixpkgs.nixlore.dev>
References: <351429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351429#issuecomment-3238731089
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Long build times are probably more effective communicating the "you might need to look into this for your specific use-case" compared to warnings only. So, I'd say that's a good thing.

No, this is the wrong approach. We make the usability of NixOS for certain people very poor and rather drives them into other package managers like Flatpak, other distros or even pinning an older nixpkgs commit instead of offering them real ways to stay informed about security issues and giving them a way to acknowledge security issues and also to ignore them if they are not applicable. 

> Is that happening? The docs for knownVulnerabilities that I read are this:

Recently packages are rather outright removed if they go EOL within a release cycle even if it is towards the end of it which often forces early migrations and extra stress. That makes very much sense if the EOL date is a few weeks after the release leaving us with a very long period of time with no support but not if the EOL date almost high fives our very next release.



> This currently has a label of `needs: community feedback` - and it leads the PRs with the most 👎 at [NixOS/nixpkgs/pulls (is:open sort:reactions--1-desc)](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen%20is%3Apr%20sort%3Areactions--1-desc).
> 
> I'd argue feedback has been given.

If you take a look at the down voted and closed PRs, you will notice that a big group of them are regarding "insecure" packages and that we offer no good way to slowly migrate of them without using lots of compute on individual end users computers. This is a big topic for many people and we have not adequately addressed it.

> `hydraPlatforms = [ ];` doesn’t stop builds on Hydra, it only prevents them from being created as their own jobs

This is a very unintuitive behavior and does not match most user expectations. When doing nix-build then you are prompted for those cases and IIRC the package rebuild count is also not honoring those packages. I don't think hydra should treat packages much different as we do when creating PRs as we otherwise might unintentionally break packages without having any chance of knowing it which is very frustrating.
