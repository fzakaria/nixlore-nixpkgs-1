From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild --target-host fails over ssh with --use-remote-sudo and `RequestTTY=force` in NIX_SSHOPTS
Date: Sat, 17 Feb 2024 18:44:57 +0000
Message-ID: <282856.c1950280830@nixpkgs.nixlore.dev>
In-Reply-To: <282856@nixpkgs.nixlore.dev>
References: <282856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282856#issuecomment-1950280830
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix was about /run/current-system/sw/bin/sudo taking precedence over /run/wrappers/bin/sudo: the former doesn't work because it isn't setuid.

Anyway, if you want to use remote sudo with `security.sudo.wheelNeedsPassword` I recommend setting `security.pam.enableSSHAgentAuth`. If you think about it, allocating a tty and typing the password is really unnecessary as you've already authenticated yourself through SSH.
