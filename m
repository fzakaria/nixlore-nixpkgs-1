From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-initrd: deprecate strip
Date: Sat, 10 May 2025 07:21:38 +0000
Message-ID: <404512.c2868573264@nixpkgs.nixlore.dev>
In-Reply-To: <404512@nixpkgs.nixlore.dev>
References: <404512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404512#issuecomment-2868573264
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this permissions-modifying code is only there in order to edit the binaries as they're copied into the tree, and stripping is the only such editing that we do. There is some consideration to be had for the fact that the source file could have undesirable permissions in the first place, but considering that the realistic use case for `make-initrd-ng` is copying files from the nix store, I don't think we have to worry about it.

Also, changes to `make-initrd-ng` cause all NixOS tests to rebuild thanks to the `shutdownRamfs`. So it's better to target staging-next. Normally, large rebuild counts go to staging, because packages aren't built by Hydra on staging. NixOS tests, however, aren't even built on staging-next, and are only rebuilt when staging-next is merged to master. So changes like this whose large rebuild count is only in the NixOS tests can go there to get to master a little faster.
