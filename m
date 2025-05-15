From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: Add option for password unlock retries + fix annoying issue
Date: Thu, 15 May 2025 19:29:56 +0000
Message-ID: <407078.c2884860817@nixpkgs.nixlore.dev>
In-Reply-To: <407078@nixpkgs.nixlore.dev>
References: <407078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407078#issuecomment-2884860817
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Hm. I'm conflicted. On the one hand, scripted initrd _does_ allow infinite tries by default, and we usually try to do what scripted initrd did. On the other hand, we usually try to leave systemd's defaults in place and let the user explicitly configure any difference.
> > > Personally, I value the latter more than the former. I think letting systemd handle its own default behavior is best, especially since it's easily configurable by the user with `crypttabExtraOpts` in this case. As for whether I actually like systemd's default behavior in this case, I think I do, because being sent to emergency mode when things aren't working is generally quite useful, and you can get out of it and retry the boot anyway pretty easily.
> > 
> > 
> > ![image](https://private-user-images.githubusercontent.com/167621692/444044620-402f202d-632d-4351-8898-d9165feba753.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NDczMTQwNzQsIm5iZiI6MTc0NzMxMzc3NCwicGF0aCI6Ii8xNjc2MjE2OTIvNDQ0MDQ0NjIwLTQwMmYyMDJkLTYzMmQtNDM1MS04ODk4LWQ5MTY1ZmViYTc1My5wbmc_WC1BbXotQWxnb3JpdGhtPUFXUzQtSE1BQy1TSEEyNTYmWC1BbXotQ3JlZGVudGlhbD1BS0lBVkNPRFlMU0E1M1BRSzRaQSUyRjIwMjUwNTE1JTJGdXMtZWFzdC0xJTJGczMlMkZhd3M0X3JlcXVlc3QmWC1BbXotRGF0ZT0yMDI1MDUxNVQxMjU2MTRaJlgtQW16LUV4cGlyZXM9MzAwJlgtQW16LVNpZ25hdHVyZT1jMmUxNmQ2NjE3OWMxZjZkNTI4N2UzMWNjOGU2MzNjMzExMGRmMmIxM2ZmMzg0ZDNkZDI2NTVhMzA3ZTViYjU1JlgtQW16LVNpZ25lZEhlYWRlcnM9aG9zdCJ9.nUJyo32Msb2bO_6PK6e6nOsleM_d0hl2Xvv66xD7Rw8)
> > This will trigger emergency mode if you put the wrong password 3 times when trying to unlock / (and all you have is password unlock)
> > Honestly, the only time setting this to a value other than 0 is useful is when you have a shared computer and unlocking an encrypted drive is optional but preferred on boot.
> 
> But this PR now defaults that value to 0, breaking this functionality. You won't get dropped into emergency nice anymore, after failing to enter the passphrase.
> 
> I think we should stick to the defaults here, maybe document more prominently how `crypttabExtraOpts` can be used to set this to infinite attempts to enter the password (or just a larger value).

Tell me a single situation where you went "man, I wish I was dropped in emergency mode for typing my password wrong 3 times even though i know i set up everything correctly".


You can literally change the behavior (I added a parameter so you can change it in a more guided way)-
