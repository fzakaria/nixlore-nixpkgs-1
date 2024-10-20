From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: new xen option fails to work
Date: Sun, 20 Oct 2024 16:42:49 +0000
Message-ID: <350051.c2425110314@nixpkgs.nixlore.dev>
In-Reply-To: <350051@nixpkgs.nixlore.dev>
References: <350051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350051#issuecomment-2425110314
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there! Thank you for your interest in the Xen hypervisor.

The logs seem to indicate you have not booted into a Xen kernel. You've mentioned you're using Lanzaboote; are you also using [this experimental PR](https://github.com/nix-community/lanzaboote/pull/387) that implements Xen support for Lanzaboote? That PR should be considered unstable at this point; for the best experience, try switching to `systemd-boot`.

**Note:** While we say "kernel" here, a Xen "kernel" is different from the kernels you set in `boot.kernelPackages`. In this context, a Xen "kernel" refers to the Xen EFI executable, `xen-4.19.0.efi`, which is turned into an UKI by the `systemd-boot` builder.
