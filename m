From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-tmpfiles: add initrd support
Date: Tue, 28 May 2024 06:20:57 +0000
Message-ID: <307528.c2134428791@nixpkgs.nixlore.dev>
In-Reply-To: <307528@nixpkgs.nixlore.dev>
References: <307528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307528#issuecomment-2134428791
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I think this is going to want two separate units, `systemd-tmpfiles-setup.service` as normal, and something like `systemd-tmpfiles-setup-sysroot.service` which could be ordered after `initrd-fs.target` and before `initrd-nixos-activation.service` or something. I assume the need for this arises from needing to setup tmpfiles before activation, right? Otherwise I'm not sure what purpose this serves.

Anyway, the reason we want to keep the normal `systemd-tmpfiles-setup.service` around is because `sysinit` is still very much a thing in initrd, and we can't just be removing tmpfiles from it. For instance, there are files that `systemd-stub` will place in the initrd that are expected to moved into a more useful and correct place by `tmpfiles`, for use by other initrd services like cryptsetup; e.g. it can place TPM2 PCR signature files in initrd that need to be copied. Or, in my case, [I copy SSH host keys from a TPM2-locked volume](https://github.com/ElvishJerricco/stage1-tpm-tailscale/blob/2c07f2a531e1557965a0d483ea694fabf9a6d5bb/boot.nix#L19-L22) so I can login and unlock sysroot.

So I think the `systemd-tmpfiles-setup-sysroot.service` idea would need `--prefix=/sysroot`, and we would need to *add* `--exclude-prefix=/sysroot` to the normal `systemd-tmpfiles-setup.service`. Heck, these might be reasonable things to take upstream, potentially.
