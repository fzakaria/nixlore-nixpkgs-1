From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] systemd: make systemd-ssh-generator work
Date: Wed, 29 Jan 2025 11:37:59 +0000
Message-ID: <372979.rc1933726058@nixpkgs.nixlore.dev>
In-Reply-To: <372979.patch.a0962df9025d@nixpkgs.nixlore.dev>
References: <372979@nixpkgs.nixlore.dev> <372979.patch.a0962df9025d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372979#discussion_r1933726058
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -405,6 +405,19 @@
>  
>  - GOverlay has been updated to 1.2, please check the [upstream changelog](https://github.com/benjamimgois/goverlay/releases) for more details.
>  
> +- systemd's {manpage}`systemd-ssh-generator(8)` now works out of the box on NixOS.
> +  - You can ssh into VMs without any networking configuration if your hypervisor configures the vm to support AF_VSOCK.
> +    It still requires the usual ssh authentication methods.
> +  - An SSH key for the root user can be provisioned using the `ssh.authorized_keys.root` systemd credential.
> +    This can be useful for booting an installation image and providing the SSH key with an smbios string.

I don't think there's a proper issue about this yet, but systemd itself would also support passing credentials via kernel params which could be very useful for VMs. But that doesn't work with our current systemd-in-stage-1 implementation. @ElvishJerricco wrote a reproducer for that in https://gist.github.com/ElvishJerricco/dca95eb4ea9fc410bd525c3b15b68fdd
