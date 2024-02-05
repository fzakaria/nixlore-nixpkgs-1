From: "Bujiraso" <Bujiraso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome Desktop: Display bounds broken & mouse-click completely unusable, userland entirely broken on 23.11
Date: Mon, 05 Feb 2024 17:07:37 +0000
Message-ID: <273549.c1927494263@nixpkgs.nixlore.dev>
In-Reply-To: <273549@nixpkgs.nixlore.dev>
References: <273549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273549#issuecomment-1927494263
X-GitHub-Login: Bujiraso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a second System76 Oryx Pro, the exact same revision Oryp8, I used the exact same config and got a different result: it works perfectly fine.

* I swapped the physical hard-drives from one machine to another to rule out literally all other hardware effects.
* I dug into the ESP (EFI System Partition) and ensured identical kernel, microcode, and systemd-boot was being delivered (for everything but the systemd-boot, NixOS already had byte-identical hash matches)

So in sum, there's only software left to test.
I even bothered to try switching to Nvidia, nouveau, modeset graphics, and swapping window managers to X11. So it's not strictly a driver or window manager problem either. Users are not automatically logged in, and the failures occur at a gdm level, so I don't see any case where it's user-data or home-manager configs interrupting the video signal chain.

This bug has been open for quite a while, and a totally unusable user desktop seems to raise no alarm or comment, so I can see that NixOS cannot deliver on the expectation to turn a single config into working system for one reason or another.

~Therefore, closing since having a usable video output isn't interesting to anyone else but me; I'll switch distros to one that is stable on video output. Best of luck.~ Leaving this for historical context... but I can't help but edit that I actually just spent weeks debugging it in silence instead. I changed my mind; "be the changelist you want to see in the world" or something, idk. I retract this statement.
