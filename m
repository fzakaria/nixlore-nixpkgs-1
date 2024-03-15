From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: migrate FODs to outputHashMode = "recursive"
Date: Fri, 15 Mar 2024 21:14:30 +0000
Message-ID: <281175.c2000448215@nixpkgs.nixlore.dev>
In-Reply-To: <281175@nixpkgs.nixlore.dev>
References: <281175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281175#issuecomment-2000448215
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge do you know if systems without the content addressed feature enabled are able to build derivations with `__contentAddressed = true;`? If fallback works and it doesn't break anything, I'm more than happy to just enabled it by default, especially if it is the best solution.

I don't know that storing it unpacked would be hugely beneficial for us, especially given that we typically also patch the packages -- I think it's better to have the unzipped directory pre-patch be temporary and be wiped when we're done building the patched copy.

EDIT: Content addressed derivations and `fetchurl` wouldn’t necessarily help if the time is being modified. I talked with @thufschmitt and he suggested switching to `fetchzip` as a solution for this problem. He also said to avoid setting `__contentAddressed = true;`, as while older versions of Nix may ignore it, newer versions of nix would error if the requisite feature is not enabled.

This change shouldn’t be too bad — since we already download all the packages and extract them to figure out what outputs they provide, I have several ways to get the hash of the tree.
