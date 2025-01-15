From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] OVMF: add `passthru.mergedFirmware` parameter; xen: use the merged OVMF blob
Date: Wed, 15 Jan 2025 00:13:07 +0000
Message-ID: <373560.c2591359021@nixpkgs.nixlore.dev>
In-Reply-To: <373560@nixpkgs.nixlore.dev>
References: <373560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373560#issuecomment-2591359021
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A question: since `OVMF_CODE.fd` is indeed the wrong blob to use, why does everything in Nixpkgs use it as the de-facto UEFI firmware blob? Why aren't we using the merged version in things like `nixos/qemu-vm`?

I couldn't find any official documentation on qemu's site for working with OVMF, but it obviously works as configured. As I understand it the split is to provide the CODE/fw as read-only, but allow for a separate VARS location for read-write state. If you combine them, this could in theory reduce security as the boot code could be modified by the VM in read-write mode.

I wasn't aware until this Xen issue that there was even a combined version. Maybe other hypervisors care as well, but qemu doesn't consider the separated files "wrong".
