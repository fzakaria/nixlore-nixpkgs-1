From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/grub: generate BLS entries"
Date: Sat, 01 Mar 2025 15:02:44 +0000
Message-ID: <385879.c2692272310@nixpkgs.nixlore.dev>
In-Reply-To: <385879@nixpkgs.nixlore.dev>
References: <385879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385879#issuecomment-2692272310
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the goal here is to make systemd kexec work, would it work out for this use-case to add a discrete option, not tied to the bootloader, which would generate the entries under /run/boot-loader-entries/? (Without putting them in the /boot folder.)

The goal was to have systemd behave the same on non-EFI booted system exactly as on EFI. But considering the mess I made by touching the BLS generation and the fact that systemd considers /run/boot-loader-entries a second-class citizen at best... I will probably just make a service that runs `kexec --load`. (`bootctl list` is not working even with my workarounds).
