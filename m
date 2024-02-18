From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Sun, 18 Feb 2024 15:51:01 +0000
Message-ID: <289593.r1887266973@nixpkgs.nixlore.dev>
In-Reply-To: <289593@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#pullrequestreview-1887266973
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks a lot for trying to make this work.

However (and maybe I should have commented it better back then) the whole design of the `systemd-confinement` module was so that you get *only* those directories you **explicitly** bind-mount (especially in `chroot-only` mode) so that at the filesystem level the attack surface is as low as possible. This is one of the distinguishing factors between `systemd-confinement` and using all kinds of `Protect*` options.

Just adding those paths to the test surely makes the test succeed, but in this case the implementation is at fault, not the test.
