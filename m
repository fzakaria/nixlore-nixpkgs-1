From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.PortMidi: more generic fix for ALSA plugin load path issue
Date: Fri, 26 Jan 2024 20:29:52 +0000
Message-ID: <279041.c1912656876@nixpkgs.nixlore.dev>
In-Reply-To: <279041@nixpkgs.nixlore.dev>
References: <279041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279041#issuecomment-1912656876
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am looking at this because this is Haskell related, but this is outside my comfort zone.
>

@maralorn Fully understand. I hope I can help clarifying as I really think the new approach would also make the Haskell side more maintainable (not requiring a package-specific patch).

Furthermore, your insights as a Haskell maintainer might still be helpful in assessing the ALSA wrapper since it uses a similar approach to what `ghcWithPackages` does (merging together otherwise modular packages using `symlinkJoin` - something which ALSA did not do until now).

> @zeuner can you maybe add a few lines here or to the commit message what this wrapper is for and how it is solving your problem.

Did you have a look at the description in https://github.com/NixOS/nixpkgs/pull/277180 ? There I wrote down how and why it was done. I can expand on it if anything remained unclear. I had to include the commit because the CI won't work without it.

> My expectation is, that if we put this new attribute undocumented into nixpkgs you might be the only user.
>

I linked the wrapper PR in various other fixes that use it so far, and also in the issue it is supposed to fix (https://github.com/NixOS/nixpkgs/issues/6860). So, I'm confident it will attract more users if it turns out to solve the ALSA plugin issue in a superior manner (which I would argue). I'm open to further suggestions for making it more visible, though.

> I also would kindly request the alsa lib maintainer @L-as for their opinion.

Good idea!
