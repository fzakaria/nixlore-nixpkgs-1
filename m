From: "YBeaugnon" <YBeaugnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation: changing virtualisation.libvirt.hooks.qemu and switching generation doesn't update symlinks
Date: Fri, 07 Feb 2025 21:30:20 +0000
Message-ID: <377609.c2644164658@nixpkgs.nixlore.dev>
In-Reply-To: <377609@nixpkgs.nixlore.dev>
References: <377609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377609#issuecomment-2644164658
X-GitHub-Login: YBeaugnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, thank you for the report, i confirm i can reproduce the issue.

I think the problem is the libvirtd-config.service unit not being restarted automatically for some reason, but i am not familiar enough with systemd oneshot to understand why.

Restarting libvirtd-config.service manually after each reboot should however fix the issue.
