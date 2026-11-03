From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS SSH decryption with boot.zfs.extraPools is worse with systemd initrd than with scripted intird
Date: Tue, 03 Nov 2026 07:43:41 +0000
Message-ID: <291223.c6598169115@nixpkgs.nixlore.dev>
In-Reply-To: <291223@nixpkgs.nixlore.dev>
References: <291223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291223#issuecomment-6598169115
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have any `fileSystems` with `neededForBoot = true` on the non-root pool, then you should be prompted for the passphrase during initrd automatically without any custom configuration, just like the root pool. If that doesn't work then that's a bug, and you would need to share your config and some detail on what you're observing.

If your non-root pool does not have any datasets in `fileSystems` with `neededForBoot = true`, then that's why I suggested before that we could have a new `boot.initrd.zfs.extraPools` option; that would make initrd import those pools the same way as the root pool, without any `fileSystems`. But this option does not currently exist.

I'm not sure what you mean about making the agent "use `--watch` in the systemd service script". The tty agent running in a service doesn't make sense, because that program is for use in the interactive user's TTY.

What I *really* recommend is just not decrypting these extra pools in initrd. A system should usually be set up so that the main root FS alone is enough to bring the rest of the system up unattended. So the encrypted root pool should just contain key files for any other encrypted datasets; that way you only have to decrypt the root FS interactively and the rest happens automatically using those key files.
