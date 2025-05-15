From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: Add option for password unlock retries + fix annoying issue
Date: Thu, 15 May 2025 09:30:45 +0000
Message-ID: <407078.c2883172266@nixpkgs.nixlore.dev>
In-Reply-To: <407078@nixpkgs.nixlore.dev>
References: <407078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407078#issuecomment-2883172266
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm. I'm conflicted. On the one hand, scripted initrd _does_ allow infinite tries by default, and we usually try to do what scripted initrd did. On the other hand, we usually try to leave systemd's defaults in place and let the user explicitly configure any difference.
> 
> Personally, I value the latter more than the former. I think letting systemd handle its own default behavior is best, especially since it's easily configurable by the user with `crypttabExtraOpts` in this case. As for whether I actually like systemd's default behavior in this case, I think I do, because being sent to emergency mode when things aren't working is generally quite useful, and you can get out of it and retry the boot anyway pretty easily.

![image](https://github.com/user-attachments/assets/402f202d-632d-4351-8898-d9165feba753)

This will trigger emergency mode if you put the wrong password 3 times when trying to unlock / (and all you have is password unlock)

Honestly, the only time setting this to a value other than 0 is useful is when you have a shared computer and unlocking an encrypted drive is optional but preferred on boot.
