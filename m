From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Sun, 13 Apr 2025 11:42:19 +0000
Message-ID: <262427.r2762738183@nixpkgs.nixlore.dev>
In-Reply-To: <262427@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#pullrequestreview-2762738183
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Sorry for the more or less rambly review here. I think in general you just need to use `freeformType` for the homebridge service and it'll make your (and user's) life way easier in the long run, since you won't need to worry about keeping the nix settings in sync with upstream.

As a bonus, it'll considerably simplify this!

Extra comments:
- Don't forget to add homebridge to the release notes (IIRC this is actually necessary for this to get merged, the others here can just be later improvements but it's always better to have it "right" from the start to avoid breaking configs.)
- Look into systemd's DynamicUser setting. Could potentially mean you don't need a `user`/`group` setting at all, if you can find a way around needing sudo for some things.
- Also look into the `StateDirectory` settings, which could mean you don't need to worry about ensuring the `/var/lib/homebridge` directories exist
- Not sure if it's the case, but if the `advertiser` setting for the bridge requires extra packages to be installed, could be nice to install them automatically.

Sorry once again. This should not be that much work to change though, hopefully. It's mostly a matter of removing code. If you want to take this to an even better level, look into adding a nixos test! Could, for now, just check that the homebridge HTTP UI is pingable, lots of examples of that in the nixos/tests directory.
