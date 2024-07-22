From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Mon, 22 Jul 2024 08:25:52 +0000
Message-ID: <324693.c2242378637@nixpkgs.nixlore.dev>
In-Reply-To: <324693@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#issuecomment-2242378637
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:

- Adds XSA patching information to `longDescription`.
  - The full description now looks something like this:

**Xen Hypervisor and related components (Standard Xen)**

Standard version of Xen. Uses forks of QEMU, SeaBIOS, OVMF and iPXE provided
by the Xen Project. This provides the vanilla Xen experince, but wastes space
and build time. A typical NixOS setup that runs lots of VMs will usually need
to build two different versions of QEMU when using this Xen derivation (one
fork and upstream).

Includes:
* `ipxe`: Xen's pinned version of iPXE.
* `ovmf`: Xen's mirror of OVMF.
* `seabios`: Xen's mirror of SeaBIOS.
* `qemu-xen`: Xen's fork of upstream QEMU.

This Xen has been patched against the following known security vulnerabilities:
* [XSA #458](https://xenbits.xenproject.org/xsa/advisory-458.html): **Double unlock in x86 guest IRQ handling.**
  >An optional feature of PCI MSI called \"Multiple Message\" allows a device
to use multiple consecutive interrupt vectors.  Unlike for MSI-X, the
setting up of these consecutive vectors needs to happen all in one go.
In this handling an error path could be taken in different situations,
with or without a particular lock held. This error path wrongly releases
the lock even when it is not currently held.

  Fixes:
  * [CVE-2024-31143](https://www.cve.org/CVERecord?id=CVE-2024-31143)
