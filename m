From: "acmelabrat" <acmelabrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_6_12: Set kvm.enable_virt_at_load to false by default
Date: Fri, 13 Dec 2024 10:45:51 +0000
Message-ID: <364860.c2541149691@nixpkgs.nixlore.dev>
In-Reply-To: <364860@nixpkgs.nixlore.dev>
References: <364860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364860#issuecomment-2541149691
X-GitHub-Login: acmelabrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would close #363887. The issue is caused by [this kernel commit](https://github.com/torvalds/linux/commit/b4886fab6fb620b96ad7eeefb9801c42dfa91741).

Tested this on a bare metal install via
```# nixos-rebuild -I nixpkgs=<git_location> boot```
~~on nixos-24.11(commit a0f3e10d9435). Can also test on master if required.~~
Tested on master (commit 7ea7a19b2d52f2cbbf066d397c434f5478512352) and nixos-24.11(commit a0f3e10d9435).

With this PR: VirtualBox works without any extra parameters and it is broken again by setting `kvm.enable_virt_at_load=1`. As described in #363887 VMs from any virtualization solution can be started in succession (not simultaneously, which is the cause of the issue).

The proposed fix is not the only possible one, but a viable one to get the ball rolling. Other possible solutions (among others):
1. Add the kernel parameter by default
2. Amend documentation to add `boot.kernelParams = [ "kvm.enable_virt_at_load=0" ];` for all virtualization solutions beside KVM

IMO starting KVM at boot is the wrong default to begin with. It surely makes sense to add this option, but it breaks every other virtualization solution other than KVM by default.
