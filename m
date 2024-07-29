From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/proxmox-image: add qemu machine type option
Date: Mon, 29 Jul 2024 09:43:06 +0000
Message-ID: <329702.r2204458235@nixpkgs.nixlore.dev>
In-Reply-To: <329702@nixpkgs.nixlore.dev>
References: <329702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329702#pullrequestreview-2204458235
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this change is a good idea. The "machine" field can have a wide range of possible values other than the two basic options in this enum. In newer versions of PVE, the exact version of q35 or i440fx can be set. Additionally, this machine flag can also be used to set the viommu type. It's best to leave this as a user-defined config set through qemuExtraConf.
