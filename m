From: "m010-cpu" <m010-cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/proxmox-image: add qemu machine type option
Date: Mon, 29 Jul 2024 18:06:24 +0000
Message-ID: <329702.c2256589427@nixpkgs.nixlore.dev>
In-Reply-To: <329702@nixpkgs.nixlore.dev>
References: <329702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329702#issuecomment-2256589427
X-GitHub-Login: m010-cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think this change is a good idea. The "machine" field can have a wide range of possible values other than the two basic options in this enum. In newer versions of PVE, the exact version of q35 or i440fx can be set. Additionally, this machine flag can also be used to set the viommu type. It's best to leave this as a user-defined config set through qemuExtraConf.

I know there is a wide range of machine type but it could be cool to have the ability to choose between the two main ones (i440fx and q35) with a simple flag and maybe more if someone want to contribute.

For the viommu part, it would be cool to integrate it directly in the machine flag or as a separate flag but I did not implemented it in this commit.

This will help all new comers to find what flag and options to use without debugging a long time to understand what settings can be passed into qemuExtraConf. 

Hope you see what I mean.
Thanks in advance.
