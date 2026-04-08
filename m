From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installation-cd-graphical-calamares-cosmic: init
Date: Wed, 08 Apr 2026 11:07:36 +0000
Message-ID: <402741.c4205794689@nixpkgs.nixlore.dev>
In-Reply-To: <402741@nixpkgs.nixlore.dev>
References: <402741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402741#issuecomment-4205794689
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things currently "broken":

1. The calamares graphical installer doesn't support COSMIC as an option (yet).
2. When polkit was upgraded from v126 to v127, upstream switched from an SUID binary to a systemd socket, breaking support for how the calamares installer starts. Calamares, at the moment, starts with a `pkexec` which appears to [break some existing setups](https://github.com/NixOS/nixpkgs/pull/473068#issuecomment-3684069490). This issue will be resolved only when upstream accommodates for this change in `cosmic-osd`.

For the moment, this PR is only intended to introduce the COSMIC ISO module. All related fixes (support for COSMIC in calamares, etc) will be addressed in their own separate PRs.

Any objections to _introducing this module_?
