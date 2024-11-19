From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] containerd: 1.7.23 -> 2.0.0
Date: Tue, 19 Nov 2024 03:23:18 +0000
Message-ID: <356618.c2484627259@nixpkgs.nixlore.dev>
In-Reply-To: <356618@nixpkgs.nixlore.dev>
References: <356618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356618#issuecomment-2484627259
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross compilation issues have been fixed by moving back to buildGoModule -- they're also tested on both Darwin and Linux now!

> Are you sure that btrfs-progs in buildInputs is needed here?

[Yes](https://github.com/containerd/containerd/blob/6b6f53cb1e0bac29d9fc8792266ed56a684a012e/BUILDING.md#build-requirements)

> wait, rebuild-darwin: 1, what?

[According to ofborg](https://gist.github.com/GrahamcOfBorg/49100e2a7e306c95602ef2afca338217), this changes `tests.devShellTools.nixos` on aarch64/x86_64-darwin 🤷🏻
