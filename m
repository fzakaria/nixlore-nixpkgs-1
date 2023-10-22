From: "Brogolem35" <Brogolem35@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hello: "`GLIBC_2.38' not found" when using LD_PRELOAD with the host system's libstdc++ (higher than nixpkgs')
Date: Sun, 22 Oct 2023 11:57:22 +0000
Message-ID: <287764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287764
X-GitHub-Login: Brogolem35
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I installed Nix native package, added the user to the group, and enabled the daemon, as it was stated in the Arch Wiki. For testing I installed the nixpkgs.hello. It was installed successfully but didn't work. The error: hello: /nix/store/whypqfa83z4bsn43n4byvmw80n4mg3r8-glibc-2.37-45/lib/libc.so.6: version GLIBC_2.38' not found (required by /usr/lib/libstdc++.so.6)".  
I also tried to install pgadmin4, as it was the reason I installed the Nix. It was also installed successfully but didn't run. The error: "/nix/store/0rwyq0j954a7143p0wzd4rhycny8i967-bash-5.2-p15/bin/bash: /nix/store/whypqfa83z4bsn43n4byvmw80n4mg3r8-glibc-2.37-45/lib/libc.so.6: version `GLIBC_2.38' not found (required by /usr/lib/libstdc++.so.6)"  
I also reported this issue on [Arch Linux Forum](https://bbs.archlinux.org/viewtopic.php?id=289714) as well, and it seems the problem is related to Nix, as Nix (in stable channel) uses glibc version 2.37-45, but the Arch uses 2.38-7.  
Nix being dependent on the libstdc++ might be the root of the issue.

**Steps To Reproduce**

1. Install nix package from pacman.
2. Enable the nix-daemon.service and add the user to the nix-users.
3. Reboot.
4. Add the channel nixpkgs-unstable or nixos-23.05 (the problem is present in both versions) and update with nix-.channel --update  
5. Install an application.  
6. Run the installed app.

**Expected behavior**

Running the installed app without any errors.

**`nix-env --version` output**

nix-env (Nix) 2.18.1

**Additional context**

I use Nix on Arch, btw.

**Priorities**

Add :+1: to [issues you find important](https://github.com/NixOS/nix/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/287764
