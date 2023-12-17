From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-channel: do not set empty nix-path when disabling channels
Date: Sun, 17 Dec 2023 19:54:38 +0000
Message-ID: <273170.c1859264917@nixpkgs.nixlore.dev>
In-Reply-To: <273170@nixpkgs.nixlore.dev>
References: <273170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273170#issuecomment-1859264917
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IIUC this change will Nix to set its hardcoded default value.
> See [github.com/search?q=repo%3ANixOS%2Fnix%20getDefaultNixPath&type=code](https://github.com/search?q=repo%3ANixOS%2Fnix%20getDefaultNixPath&type=code)

From my testing, NIX_PATH takes precedence over that hardcoded default. If I unset `NIX_PATH`, then indeed channels from the default config are picked up, but if I set `NIX_PATH` to empty then no channels can be used.

IIUC when `channels.enable = false`, `NIX_PATH` is set to empty, and therefore I'd say it's the expected behaviour.
