From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Thu, 08 Aug 2024 11:39:14 +0000
Message-ID: <324911.c2275608390@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2275608390
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

w.r.t SecureBoot: I got an answer from the upstream Xen developers, and while Xen *can* verify the kernel by using the ShimLock protocol, we don't support Shim in Lanzaboote at all. The only way to get SecureBoot on Xen is to pack and sign a massive UKI with a copy of the kernel and initrd, vanilla systemd-boot style. I guess once we get to that, we add a warning to the option that enables SecureBoot, as users will need a massive ESP to store multiple Xen entries (plus the normal NixOS entries)

When packing a kernel, the xen.cfg entries no longer matter, so we'll set them to `uki` so we can know the type of Xen UKI when inspecting the binary. (though the file size is a good enough indicator already)
