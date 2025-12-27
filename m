From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OVMF.fd: Hardcoded directory on virt-manager (can break if profile don't referrence ovmf in the configuration after nix-collect-garbage)
Date: Sat, 27 Dec 2025 19:26:30 +0000
Message-ID: <378894.c3694174026@nixpkgs.nixlore.dev>
In-Reply-To: <378894@nixpkgs.nixlore.dev>
References: <378894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378894#issuecomment-3694174026
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However they changed the naming for some reason so you'll need to manually edit the XML to fix the paths (something like replacing `/run/libvirtd/nix-ovmf/OVMF-CODE.fd` with `/run/libvirtd/nix-ovmf/edk2-x86_64-secure-code.fd` or similar under the Overview tab in virt-manager (or similar))

The required change is documented in the release notes ([diff](https://github.com/NixOS/nixpkgs/pull/421549/files), [rendered](https://nixos.org/manual/nixos/stable/release-notes#sec-release-25.11-incompatibilities)), and also got posted to NixOS Discourse's [Breaking change announcement for unstable](https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574/101) thread, customarily.

File name changes were done to reuse QEMU ones as-is, so it's a lot more internet search friendly. OVMF name was reused between x86 and x86_64 architectures as well. It wasn't possible to make this non-breaking without the ability to introspect existing configs. Furthermore, QEMU also brings riscv and loongarch architeture edk2 EFI images, which didn't have symbolic nams like OVMF or AAVMF.  It wasn't a lazy decision or oversight to rename these.
