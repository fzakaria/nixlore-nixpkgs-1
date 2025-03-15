From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/profiles/base: support bcachefs
Date: Sat, 15 Mar 2025 19:50:39 +0000
Message-ID: <361461.c2726966292@nixpkgs.nixlore.dev>
In-Reply-To: <361461@nixpkgs.nixlore.dev>
References: <361461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361461#issuecomment-2726966292
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tasks/filesystems/bcachefs.nix is relevant in that our normal ISO uses the default LTS kernel (which is 6.12 now) that supports Bcachefs, while the current module requires the latest kernel, which is unnecessary now.

What I meant was that the module doesn't *do* anything relevant to the ISO. Yes, it currently unnecessarily sets `kernelPackages` and that should be removed now that 6.12 is the default, but that's not what I'm talking about. I'm saying the module is largely there to facilitate adding the relevant binaries to initrd and to support automatic unlocking of encrypted bcachefs file systems at boot, neither of which is relevant to the ISO. i.e. The only thing the user needs to do to have bcachefs working with the ISO already is `nix-shell -p bcachefs-tools`. The barrier to using bcachefs without adding it by default is extremely minimal.

> BTW Kent is optimistic about https://github.com/systemd/systemd/issues/36361#issuecomment-2653459460.

That doesn't matter. It *currently is* experimental. Not to mention, Kent was optimistic about going mainline soon for years before it actually did. His optimism has nothing to do with the real time span.
