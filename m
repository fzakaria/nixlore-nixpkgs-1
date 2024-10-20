From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcache-tools: fix udev patch to use bash from explicit path
Date: Sun, 20 Oct 2024 22:27:30 +0000
Message-ID: <350030.c2425259634@nixpkgs.nixlore.dev>
In-Reply-To: <350030@nixpkgs.nixlore.dev>
References: <350030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350030#issuecomment-2425259634
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interestingly I did remove that earlier and it was still failing. Like I said there is some cache that kept on building the same derivation, which was only fixed when I changed the derivation of bcache-tools.

When changing that config, you'd need to do a successful rebuild before it takes effect, since you actually need the modified config file in etc and you need to have restarted the nix deamon.
If you just change the value, you'll still be building with the previous config with a broken sandbox.
Maybe that's why it didn't seem to work?

> https://git.sr.ht/~pimeys/nixos/commit/02583de0060e4a879bdaf8b5156a5b96e823b493
> 
> Also interestingly this has been working for years for me, and the reason I added this in 2021 is unclear today. Oh well, maybe we merge this and I also remove this hack from my config.

Yeah, something must've changed recently. I'm actually surprised that you didn't encounter any other breakage in all that time. It's a good thing actually, it means that few things actually rely on `/bin/sh` being there.
