From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/azure: move image-specific configs from azure-common to azure-image, fix console output
Date: Fri, 20 Dec 2024 11:38:53 +0000
Message-ID: <359365.c2556832585@nixpkgs.nixlore.dev>
In-Reply-To: <359365@nixpkgs.nixlore.dev>
References: <359365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359365#issuecomment-2556832585
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have any recommandation to cross compile the Arm Image I haven't been able to figure it out for now.

In the GitHub Actions of test flake (later switched to Garnix for native aarch64 building), I leveraged QEMU to emulate ARM to build the image so the nix store hashes could be consistent with building natively on ARM machines. To cross-compile you may need to override `stdenv` in the input nixpkgs to use cross-compilation toolchain (learn more at https://nix.dev/tutorials/cross-compilation.html), but all built packages will result in different nix store hashes. Meaning, when you apply the cross-built image to a VM, you will have to rebuild everything on the first local nixos rebuild.

> I also believe an improvement (could be in a follow up PR) may be to have `nixos-generate-config` script, add them (azure virtualisation module) in the `hardware-configuration.nix` generated file if it's easy to detect that we're running on Azure from the inside of the VM.

I don't know any offline way of easily detecting whether VM is running on Azure yet. Azure runs a special version of Windows on their bare-metal and uses the same Hyper-V hypervisor found on any Windows client (with some additional special features). But I like this idea, I will try to do some research on whether such detection is possible in coming weeks.
