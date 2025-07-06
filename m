From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: Make all OVMF images from QEMU package available
Date: Sun, 06 Jul 2025 08:07:53 +0000
Message-ID: <421549.r2991088094@nixpkgs.nixlore.dev>
In-Reply-To: <421549@nixpkgs.nixlore.dev>
References: <421549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421549#pullrequestreview-2991088094
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look good. I also tested it on one of my hosts where I frequently ran into this issue because it was using secure boot.

After changing the entries in XML everything works.

I found the easiest way to edit the XML is by just deleting `<loader>` and `<nvram>` and than saving the file. Libvirt will creat the entries again with the correct pahts, which are now pointing to `/run/libvirt/nix-ovmf`.

Reviewed-by: bachp <bachp@users.noreply.github.com>
