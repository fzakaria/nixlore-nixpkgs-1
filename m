From: "jayay" <jayay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gprbuild, gnatprove: configure for aarch64
Date: Sat, 29 Mar 2025 13:17:55 +0000
Message-ID: <394093.c2763360541@nixpkgs.nixlore.dev>
In-Reply-To: <394093@nixpkgs.nixlore.dev>
References: <394093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394093#issuecomment-2763360541
X-GitHub-Login: jayay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey @jiegec,
> Somehow it failed to evaluate on aarch64-linux: https://logs.ofborg.org/?key=nixos/nixpkgs.394093&attempt_id=3a96b948-bf61-47cd-af8f-6d57f94abba4

This has been the case before as well, right?

The logs show the build failing for `gnatprove` under GNAT 13. Only GNAT 14 works on aarch64-linux for now, so explicitly building `gnat14Packages.gnatprove` works.

This will be fixed, once  `gnatPackages`  will be set to `gnat14Packages` in `all-packages.nix`.
