From: "impl" <impl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p4{,d,v}: upgrade, use GitHub as a mirror
Date: Wed, 23 Oct 2024 00:58:55 +0000
Message-ID: <350557.c2430585176@nixpkgs.nixlore.dev>
In-Reply-To: <350557@nixpkgs.nixlore.dev>
References: <350557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350557#issuecomment-2430585176
X-GitHub-Login: impl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not a fan of using github for this purpose.  At least with archive.org we can be pretty sure it was a file pulled from the official site on a particular date.
> 
> It would be great if we could get stable download links from upstream...
> 

I agree it's not great. You can compare the hashes at the time of publication to make sure they match up so there's some provenance but then they go and change the SHA256SUMS file too later...

I've had a few conversations about this with the Helix Core product team over the years and their perspective is basically that they don't want to keep buggy or outdated code available and it's downstream responsibility to figure this problem out. I don't anticipate it changing anytime soon sadly.

> This only seems to be true for p4d. p4v is unfreeRedistributable and p4 is free.

I believe anything that needs an unfree flag to install doesn't get included in the NixOS cache (so p4d and p4v). But you're right, p4 itself would be fine, assuming the Wayback Machine is actually available when Hydra picks it up of course.

Any other ideas for how to mirror it? Maybe there's another distro repository we can yoink it from...
