From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild` hangs when building/switching system
Date: Wed, 19 Jun 2024 18:53:24 +0000
Message-ID: <319440.c2179315798@nixpkgs.nixlore.dev>
In-Reply-To: <319440@nixpkgs.nixlore.dev>
References: <319440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319440#issuecomment-2179315798
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. I tried running `nix store verify` on all of `/etc/systemd/system/**/*.service | grep -v '/dev/null'` and found no errors.

Eventually I just tried `sudo systemctl stop nixos-rebuild-switch-to-configuration.service` and the `nixos-rebuild switch` immediately succeeded. ¯\\\_(ツ)_/¯
