From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/filesystems: fix special file-systems for systemd-nspawn
Date: Fri, 04 Oct 2024 11:10:55 +0000
Message-ID: <345899.c2393457896@nixpkgs.nixlore.dev>
In-Reply-To: <345899@nixpkgs.nixlore.dev>
References: <345899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345899#issuecomment-2393457896
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what about when we don't have `initrd`? looks like stage 2 references `/run` [once](https://github.com/NixOS/nixpkgs/blob/5d4ab3a73eade1160ebd51e4b35aa7a0cc38fe9e/nixos/modules/system/boot/stage-2-init.sh#L121)

that single line should probably be fine to move to a systemd service (or even tmpfiles rule that only runs on boot?)... cool! great suggestion @arianvp
