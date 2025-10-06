From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/clamav: add ClamAV on-access scanner support
Date: Mon, 06 Oct 2025 13:19:06 +0000
Message-ID: <375635.c3371611015@nixpkgs.nixlore.dev>
In-Reply-To: <375635@nixpkgs.nixlore.dev>
References: <375635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375635#issuecomment-3371611015
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased to pick up latest workflow.

I also expanded the description of `services.clamav.clamonacc.enable` to include detailed documentation.

~~@zarelit I tried to add a NixOS test but couldn't as ClamAV doesn't want to start without having any definition database; but currently there's no easy way to obtain a definition without calling `freshclam`, which cannot be done inside sandbox NixOS test as it needs Internet access.~~

Actually I found that I could generate a custom signature database with `sigtool` and then put it under `/var/lib/clamav` using `tmpfiles.d`. This is now implemented in `nixos/tests/clamav.nix`.
