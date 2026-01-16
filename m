From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/getty: only include if `config.console.enable == true`
Date: Fri, 16 Jan 2026 12:16:15 +0000
Message-ID: <363533.c3759774544@nixpkgs.nixlore.dev>
In-Reply-To: <363533@nixpkgs.nixlore.dev>
References: <363533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363533#issuecomment-3759774544
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also... `systemd-vconsole-setup.service` already has a `ConditionPathExists=/dev/tty0` anyway. So it's not gonna be enabled when there is no virtual console. Doing this logic in nix just complicates things IMO. We should unconditionally include the unit.
