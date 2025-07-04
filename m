From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: Make all OVMF images from QEMU package available
Date: Fri, 04 Jul 2025 22:12:46 +0000
Message-ID: <421549.c3037310365@nixpkgs.nixlore.dev>
In-Reply-To: <421549@nixpkgs.nixlore.dev>
References: <421549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421549#issuecomment-3037310365
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To ease reviewing the outcome of the change, here are some observations as shell command outputs:
```sh
# /var/lib/qemu/firmware points to the package of firmware descriptors
% readlink /var/lib/qemu/firmware
/nix/store/3c6rywbskrh9lj3k17xyj15w86y7zns0-qemu-ovmf-metadata

% ls -1 /var/lib/qemu/firmware/
50-edk2-i386-secure.json
50-edk2-x86_64-secure.json
60-edk2-aarch64.json
60-edk2-arm.json
60-edk2-i386.json
60-edk2-loongarch64.json
60-edk2-riscv64.json
60-edk2-x86_64.json

# The descriptors point to a stable path outside of nix store
% jq -rs '[.[] | .mapping.executable.filename, .mapping."nvram-template".filename] | unique | .[]' /var/lib/qemu/firmware/*
/run/libvirt/nix-ovmf/edk2-aarch64-code.fd
/run/libvirt/nix-ovmf/edk2-arm-code.fd
/run/libvirt/nix-ovmf/edk2-arm-vars.fd
/run/libvirt/nix-ovmf/edk2-i386-code.fd
/run/libvirt/nix-ovmf/edk2-i386-secure-code.fd
/run/libvirt/nix-ovmf/edk2-i386-vars.fd
/run/libvirt/nix-ovmf/edk2-loongarch64-code.fd
/run/libvirt/nix-ovmf/edk2-loongarch64-vars.fd
/run/libvirt/nix-ovmf/edk2-riscv-code.fd
/run/libvirt/nix-ovmf/edk2-riscv-vars.fd
/run/libvirt/nix-ovmf/edk2-x86_64-code.fd
/run/libvirt/nix-ovmf/edk2-x86_64-secure-code.fd

# Image and template files under /run/libvirt/nix-ovmf are symlinks to their
# canonical paths under of QEMU package used by virtualisation.libvirtd module.
% \ls -l /run/libvirt/nix-ovmf | cut -d ' ' -f 9-
edk2-aarch64-code.fd -> /nix/store/w094gkcbv6w3n0c9q6ydgz73w1fx11j7-qemu-10.0.0/share/qemu/edk2-aarch64-code.fd
edk2-arm-code.fd -> /nix/store/w094gkcbv6w3n0c9q6ydgz73w1fx11j7-qemu-10.0.0/share/qemu/edk2-arm-code.fd
edk2-arm-vars.fd -> /nix/store/w094gkcbv6w3n0c9q6ydgz73w1fx11j7-qemu-10.0.0/share/qemu/edk2-arm-vars.fd
edk2-i386-code.fd -> /nix/store/w094gkcbv6w3n0c9q6ydgz73w1fx11j7-qemu-10.0.0/share/qemu/edk2-i386-code.fd
edk2-i386-secure-code.fd -> /nix/store/w094gkcbv6w3n0c9q6ydgz73w1fx11j7-qemu-10.0.0/share/qemu/edk2-i386-secure-code.fd
edk2-i386-vars.fd -> /nix/store/w094gkcbv6w3n0c9q6ydgz73w1fx11j7-qemu-10.0.0/share/qemu/edk2-i386-vars.fd
edk2-loongarch64-code.fd -> /nix/store/w094gkcbv6w3n0c9q6ydgz73w1fx11j7-qemu-10.0.0/share/qemu/edk2-loongarch64-code.fd
edk2-loongarch64-vars.fd -> /nix/store/w094gkcbv6w3n0c9q6ydgz73w1fx11j7-qemu-10.0.0/share/qemu/edk2-loongarch64-vars.fd
edk2-riscv-code.fd -> /nix/store/w094gkcbv6w3n0c9q6ydgz73w1fx11j7-qemu-10.0.0/share/qemu/edk2-riscv-code.fd
edk2-riscv-vars.fd -> /nix/store/w094gkcbv6w3n0c9q6ydgz73w1fx11j7-qemu-10.0.0/share/qemu/edk2-riscv-vars.fd
edk2-x86_64-code.fd -> /nix/store/w094gkcbv6w3n0c9q6ydgz73w1fx11j7-qemu-10.0.0/share/qemu/edk2-x86_64-code.fd
edk2-x86_64-secure-code.fd -> /nix/store/w094gkcbv6w3n0c9q6ydgz73w1fx11j7-qemu-10.0.0/share/qemu/edk2-x86_64-secure-code.fd


# Querying Q35 machine supported firmware image paths
% xmllint --xpath '/domainCapabilities/os/loader/value/text()' <(virsh -c qemu:///system domcapabilities --machine q35)
/run/libvirt/nix-ovmf/edk2-x86_64-secure-code.fd
/run/libvirt/nix-ovmf/edk2-x86_64-code.fd
```
