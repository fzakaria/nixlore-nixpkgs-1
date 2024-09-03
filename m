From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [v2] rust: Write to .cargo/config.toml instead of .cargo/config
Date: Tue, 03 Sep 2024 16:29:10 +0000
Message-ID: <331167.c2326955541@nixpkgs.nixlore.dev>
In-Reply-To: <331167@nixpkgs.nixlore.dev>
References: <331167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331167#issuecomment-2326955541
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an improvement over the status quo either way, but: this doesn’t adjust the `fetchCargoTarball` behaviour, which is good, but that means it’s still writing to the deprecated location. Doesn’t that mean we’ll still get warnings if we don’t `mv` or `ln` it in the build hooks? Do we not use those files at all somehow?
