From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xivlauncher-rb: init at 1.0.8.2
Date: Sun, 31 Mar 2024 03:01:00 +0000
Message-ID: <300317.r1970081098@nixpkgs.nixlore.dev>
In-Reply-To: <300317@nixpkgs.nixlore.dev>
References: <300317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300317#pullrequestreview-1970081098
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not tested the -rb launcher, and cannot commit to doing so in the future, but I don't have any particularly compelling argument as to why this shouldn't be merged if someone else can.

It would be nice to have `xivlauncher` and `xivlauncher-rb`, rather than `xivlauncher.override { useRbPatchedLauncher = true; }`; unfortunately I don't think there's a particularly great way of doing that with by-name packages right now. (maybe you could add something to all-packages.nix, but then you'd end up duplicating an awful lot of the `postFixup` machinery, and I don't know how it'd interact with `buildDotnetModule`.) I had a brief go at getting `xivlauncher` and `xivlauncher.rb` to work (via `passthru.rb`) but couldn't figure it out.

The other alternative I guess would be to do what nvtop did, and have `xivlauncherPackages.default` and `xivlauncherPackages.rb`, but that seems strictly worse...
