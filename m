From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/config/sysctl: enable common TOCTOU vulnerability mitigations
Date: Thu, 03 Jul 2025 22:42:35 +0000
Message-ID: <391473.c3033876042@nixpkgs.nixlore.dev>
In-Reply-To: <391473@nixpkgs.nixlore.dev>
References: <391473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391473#issuecomment-3033876042
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that these sysctls are already being set as part of the systemd defaults: https://github.com/systemd/systemd/blob/main/sysctl.d/50-default.conf#L50

> This feels spooky. Do we have evidence of other distros shipping this?

Debian & Ubuntu: https://salsa.debian.org/kernel-team/linux-base/-/blob/debian/latest/sysctl.d/50-default.conf?ref_type=heads#L50

Please note the slight variation in the default values. The value `2` extends the protection for `protected_fifos` and `protected_regular` to non-owned group-writable sticky directories, in addition to world-writable ones like `/tmp`.
