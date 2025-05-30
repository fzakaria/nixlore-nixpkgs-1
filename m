From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic: some apps crash when connected screen is turned off and back on
Date: Fri, 30 May 2025 10:30:34 +0000
Message-ID: <412073.c2921954431@nixpkgs.nixlore.dev>
In-Reply-To: <412073@nixpkgs.nixlore.dev>
References: <412073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412073#issuecomment-2921954431
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How frequent are these crashes? I don't use konsole, kate, floorp or thunderbird but do use Firefox. I haven't had Firefox crash on me yet but lets troubleshoot it.

Can you launch Kate/Konsole from the command line (preferably from a tmux session so you don't loose your crash log) and paste the crash log here? Please also include the logs from `journalctl -b 0` (only include logs upto 1 minute before and after the crash, not more).

A few more questions:
1. Do you have XWayland enabled or disabled? That is the option `desktopManager.cosmic.xwayland.enable`. If you haven't configured it, it defaults to `true` (enabled).
2. Do you have any other DE or WM enabled alongside COSMIC? If yes, can you share which one(s)?
3. Are you using Nvidia GPU as primary? If yes, does your system have a non-Nvidia GPU (like an iGPU) that you can switch to? If yes, can you try reproducing the same crash when your non-Nvidia GPU is your primary?
4. If you are not using an Nvidia GPU as primary, what kernel version is your system on? If you haven't set a kernel version, it will default to using the longterm kernel (v6.6.y on nixos-24.11 and v6.12.y on nixos-25.05). Can you try reproducing the same issue with the newly released v6.15.y kernel?
5. Can you share the output of `journalctl -b 0 -xeu systemd-oomd.service`?
