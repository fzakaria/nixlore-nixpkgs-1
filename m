From: "FirelightFlagboy" <FirelightFlagboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Need help resolving node-gyp issue for new package (scrypted)
Date: Mon, 17 Feb 2025 17:06:17 +0000
Message-ID: <372605.c2663679630@nixpkgs.nixlore.dev>
In-Reply-To: <372605@nixpkgs.nixlore.dev>
References: <372605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372605#issuecomment-2663679630
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick glance at the log you've provided seems to indicate that you are mixing the version of `nodejs` (`20.18.1` with `22.11.0`).

That seems to be confirmed by

https://github.com/omares/nix-homelab/blob/b3abbad2782a2580c6f4dcc1889055ad7d989b3f/modules/packages/scrypted.nix#L11

Where you use `nodejs_20` to build the package, but in your custom hook https://github.com/omares/nix-homelab/blob/b3abbad2782a2580c6f4dcc1889055ad7d989b3f/modules/packages/hooks.nix#L15

You use `nodejs` which is currently `22.x`, maybe that what's causing the issue 🤔
