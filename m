From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [v2] rust: Write to .cargo/config.toml instead of .cargo/config
Date: Thu, 05 Sep 2024 15:36:09 +0000
Message-ID: <331167.c2332048710@nixpkgs.nixlore.dev>
In-Reply-To: <331167@nixpkgs.nixlore.dev>
References: <331167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331167#issuecomment-2332048710
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is an improvement over the status quo either way, but: this doesn’t adjust the `fetchCargoTarball` behaviour, which is good, but that means it’s still writing to the deprecated location. Doesn’t that mean we’ll still get warnings if we don’t `mv` or `ln` it in the build hooks? Do we not use those files at all somehow?

~~code comments say this only applies when depending on a git repo. I'm not sure if I built one of those explicitly, let me check (currently rebuilding everything as I ran a gc and did not cache any of this remotely ...)~~

Honestly I'm not sure why its not warning any more even without the mv or ln, as you suggest. I suspect it has to do with difference between $CARGO_HOME/config vs $CARGO_HOME/config.toml and where fetchCargoTarball writes the config to $name/.cargo/config. Looks like cargo is not warning about the latter case. I have a hunch that will change one day and then I'm not sure what we can do w/o causing the FOD hashes to be wrong.
