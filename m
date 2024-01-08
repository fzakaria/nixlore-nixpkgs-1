From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-channel: do not set empty nix-path when disabling channels
Date: Mon, 08 Jan 2024 04:45:11 +0000
Message-ID: <273170.c1880379365@nixpkgs.nixlore.dev>
In-Reply-To: <273170@nixpkgs.nixlore.dev>
References: <273170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273170#issuecomment-1880379365
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth

> the channel data still exists in `/nix/var/...` and can therefore still be found by Nix,

> If a system has not been manually cleaned after disabling `nix.channel.enable`, this will cause the old channel data to be used again.

As stated by @nbdd0121, this is not true. When `NIX_PATH` is set, which is [the current behavior](https://github.com/NixOS/nixpkgs/blob/0f2cd554b4e27985fc0be700d5bbb6ddb066b792/nixos/modules/config/nix-channel.nix#L95) no matter if channel is enabled, it is used instead of the builtin default value that you mentioned. Thus the old channel data is still ignored.

It's already [covered by the test `nixosTests.installer.switchToFlake`](https://github.com/NixOS/nixpkgs/blob/46ae0210ce163b3cba6c7da08840c1d63de9c701/nixos/tests/installer.nix#L404-L412), which still succeeds on this PR.
