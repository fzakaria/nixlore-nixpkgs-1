From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use containers for NixOS tests?
Date: Thu, 24 Oct 2024 09:13:30 +0000
Message-ID: <350899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350899
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

So this just occurred to me: Why do we use VMs to run NixOS tests when we could (in theory) start ourself a systemd with NixOS inside of a namespace? nixos-containers via systemd-nspawn is already a thing, we just need to do it without the nested systemd needing to interact with the host system's systemd which I believe systemd-nspawn requires. I've heard of systemd being ran inside of docker containers before, so it ought to be possible somehow.

Containers should have all the features we need for NixOS tests: we can have multiple nodes via multiple containers and networking between containers has been a thing for many years.  
They would be much lighter on resources, likely much quicker due to no emulation overhead or kernel boot times, and wouldn't require KVM. This could allow us to run most NixOS tests via a userspace emulator or in systems that do not allow nested VMs (i.e. macOS). 

Of course things like bootloader, systemd, networking and installer tests should remain VMs but practically everything else could just be lightweight containers.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350899
