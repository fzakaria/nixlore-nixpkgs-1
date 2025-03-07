From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enable update scripts for several packages
Date: Fri, 07 Mar 2025 16:54:34 +0000
Message-ID: <383830.c2706945768@nixpkgs.nixlore.dev>
In-Reply-To: <383830@nixpkgs.nixlore.dev>
References: <383830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383830#issuecomment-2706945768
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can I ask what the motivation is to add nix-update to these packages? nix-update will also work without this attribute - it's mainly useful to hardcode custom flags for nix-update.
> 
> Oh, I didn't know that. Though, I think it would be good to add in order to tell the reader of these files what has been tested and the preferred method. Should I leave them or do you want me to drop these patches?

I would say this adds a bit of clutter if we would add this for all packages, since I assume a high percentage of nixpkgs packages actually should work with that. I think it's fine if you do that for the packages that you are the maintainer of, if you want to use `nix-shell maintainers/scripts/update.nix` to update all of your own packages. Adding it for random packages might actually make things slower because the ryantm bot will usually directly update packages and only use the updateScript if specified.
