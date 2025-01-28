From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yabridge: misbehaving plugins
Date: Tue, 28 Jan 2025 00:08:20 +0000
Message-ID: <375460.c2617232648@nixpkgs.nixlore.dev>
In-Reply-To: <375460@nixpkgs.nixlore.dev>
References: <375460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375460#issuecomment-2617232648
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I narrowed down the breakage to [this commit](https://github.com/NixOS/nixpkgs/commit/dea5930f0ed8c29d3758d5ade9898b4e99d80b74) which upgrades wine from 9.20 -> 9.22.

So this isn't a problem specific to Nix, but I'll leave this open until this is fixed upstream: https://github.com/robbert-vdh/yabridge/issues/382

> I reverted to v9.21(which everyone says fixes the offset issue in Yabridge discord) by changing the version and hash alone didn't work. So I believe a change was made to the derivation itself that broke it.

@DaKingof Did you re-sync your plugins with yabridgectl after the downgrade?

> Here's my workaround, I have no idea why this works to be honest:

@letmeiiiin It's likely your flake still has `wineWowPackages.staging` pointed to a wine version before 9.22.
