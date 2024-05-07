From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add support for soft-reboot
Date: Tue, 07 May 2024 21:52:02 +0000
Message-ID: <309911.c2099375436@nixpkgs.nixlore.dev>
In-Reply-To: <309911@nixpkgs.nixlore.dev>
References: <309911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309911#issuecomment-2099375436
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neat follow-up; now that `soft-reboot` can be used as an alternative to `switch-to-configuration switch`

Make a version of `switch-to-configuration.pl` that is:

1. **Not** perl
2.  Only sets `/nix/var/nix/profiles/system` and `/run/next-system` and nothing else
3. installs bootloader entries
4.  throws away all the  systemd service start/stopping code as it's not needed anymore
