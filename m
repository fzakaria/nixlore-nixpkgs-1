From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: drop scripted initrd networking
Date: Fri, 23 Feb 2024 18:36:15 +0000
Message-ID: <287043.c1961810840@nixpkgs.nixlore.dev>
In-Reply-To: <287043@nixpkgs.nixlore.dev>
References: <287043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287043#issuecomment-1961810840
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fully implementing #251388 should leave no reasons to continue using scripted initrd networking

Is that even a necessary condition? As far as I can tell, scripted networking doesn't support those options in initrd anyway. For example, [`networking.vlans` creates systemd units in stage 2](https://github.com/NixOS/nixpkgs/blob/8314af158f26563abf1f3ff4b95812afe8521a37/nixos/modules/tasks/network-interfaces-scripted.nix#L566-L593), and it doesn't appear to do anything in stage 1/initrd.
