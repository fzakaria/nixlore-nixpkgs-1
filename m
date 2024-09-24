From: "opl-" <opl-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE/SDDM fails to start on NVIDIA proprietary driver v560.35.03 + Kernel 6.11.0 (Could not initialize egl/EGL not available)
Date: Tue, 24 Sep 2024 09:27:17 +0000
Message-ID: <344167.c2370753126@nixpkgs.nixlore.dev>
In-Reply-To: <344167@nixpkgs.nixlore.dev>
References: <344167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344167#issuecomment-2370753126
X-GitHub-Login: opl-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linking issue #343774 as it might be related, but the errors in the logs given there differ from mine.

[This](https://github.com/NixOS/nixpkgs/issues/343774#issuecomment-2367817062) comment on that issue links to [an Arch forum thread](https://bbs.archlinux.org/viewtopic.php?pid=2196620#p2196620), where someone explains the issue is caused by "simpledrm" not being automatically disabled by the NVIDIA driver due to header changes in kernel v6.11.0.

SDDM and KDE start correctly when testing the suggested workaround by adding `initcall_blacklist=simpledrm_platform_driver_init` to kernel parameters with the open kernel modules, but it causes console TTYs to freeze almost immediately during boot, eternally showing only the first two lines of boot logs. I think KDE crashed twice without the open kernel module.

To quickly test if this will fix the issue, I selected the NixOS generation with kernel v6.11.0 in grub, pressed `[e]`, then added `initcall_blacklist=simpledrm_platform_driver_init` at the end of the text box at the bottom, separated from the rest by a space, and pressed `[enter]` to boot.
