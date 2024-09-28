From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gamemode scripts are not merged
Date: Sat, 28 Sep 2024 14:52:27 +0000
Message-ID: <343575.c2380668767@nixpkgs.nixlore.dev>
In-Reply-To: <343575@nixpkgs.nixlore.dev>
References: <343575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343575#issuecomment-2380668767
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spelunking through more of the source code, it looks like gamemode just appends each script to a list ([here](https://github.com/FeralInteractive/gamemode/blob/c54d6d4243b0dd0afcb49f2c9836d432da171a2b/daemon/gamemode-config.c#L325)), so using `listsAsDuplicateKeys` works. Trying this on my local config seems to confirm that hypothesis, so I'll make a PR for this.
