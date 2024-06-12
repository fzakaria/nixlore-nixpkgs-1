From: "alexkireeff" <alexkireeff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hardened: some packages checks fail in nix build
Date: Wed, 12 Jun 2024 04:32:14 +0000
Message-ID: <287194.c2162085415@nixpkgs.nixlore.dev>
In-Reply-To: <287194@nixpkgs.nixlore.dev>
References: <287194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287194#issuecomment-2162085415
X-GitHub-Login: alexkireeff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building coreutils using 842d9d80cfd4560648c785f8a4e6f3b096790e19 using a hardened profile and it failed with the same error, when I run `sudo sysctl kernel.unprivileged_userns_clone=1` the build succeeds, so the issue is likely [this](https://github.com/NixOS/nixpkgs/blob/6ffc314bd9423ac28f58502889b075bfce71a5c2/nixos/modules/profiles/hardened.nix#L34) line of the hardened profile.

I think this is the same underlying problem as [this](https://discourse.nixos.org/t/logrotate-config-fails-due-to-missing-group-30000/28501/8).

There is a similar issue here: https://github.com/NixOS/nix/issues/6898
