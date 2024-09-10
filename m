From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar: include the systemd user unit
Date: Tue, 10 Sep 2024 11:01:34 +0000
Message-ID: <340874.c2340348587@nixpkgs.nixlore.dev>
In-Reply-To: <340874@nixpkgs.nixlore.dev>
References: <340874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340874#issuecomment-2340348587
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right. I included the change to no longer define the service in the module.

Compared to the other PR, this one:
1. does not include an unneeded `systemd` input to the nix expression
2. ~~does not set unneeded attributes on the service (the `wantedBy` on `graphical-session.target) is already present in the unit included in the package)~~

I don't really mind either way, but unless anyone has comments on this PR, we can just merge it instead of fixing up the other one that is a year old.
