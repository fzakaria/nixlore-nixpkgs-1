From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hyperv-guest: drop fb_hyperv in favor of drm_hyperv
Date: Fri, 17 Jan 2025 10:01:35 +0000
Message-ID: <372743.c2597865492@nixpkgs.nixlore.dev>
In-Reply-To: <372743@nixpkgs.nixlore.dev>
References: <372743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372743#issuecomment-2597865492
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem reliably reproduces with the updated kernel image on my system running Windows 11 Enterprise 23H2 build 22631.4751 with experience pack 1000.22700.1055.0. This machine is fairly stringently locked down; outside of specific approved interfaces (such as for setting up and running Hyper-V VMs) I don't have admin access to it.

Problem does not reproduce with the updated kernel image on my system running Windows 11 Enterprise 24H2 build 26120.2705  with experience pack 1000.26100.42.0. This machine is itself a VM, with the machine in the previous paragraph as a host with nested virtualisation enabled. I am a system administrator on this machine.

Notably, generating a version 11.0 VM on the first machine, exporting it and copying it to the second machine – so it's still a version 11.0 VM rather than the version 12.0 that the second machine would create itself – has things working. That implies whatever the relevant difference is, it's not the VM configuration version but something else about the host system. As you say, it's not the first time VM behaviour changes between Windows versions, but I _am_ surprised by the difference in behaviour!

I'm currently rebuilding test images for the broken and fixed-but-without-the-updated-kernel cases to run on the second machine, just to check if I'm able to reproduce the original problem there.
