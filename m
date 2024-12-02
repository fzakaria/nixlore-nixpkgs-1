From: "TimP4w" <TimP4w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM + GNOME crashes after 20 seconds with autologin, systemd initrd, and plymouth enabled.
Date: Mon, 02 Dec 2024 20:09:53 +0000
Message-ID: <309190.c2512684577@nixpkgs.nixlore.dev>
In-Reply-To: <309190@nixpkgs.nixlore.dev>
References: <309190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309190#issuecomment-2512684577
X-GitHub-Login: TimP4w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had some similar issues in the past few days after trying to enable both autologin and plymouth and tested different combinations:

* Plymouth only: first login immediately killed and brought back to gdm login, second login works (90% of the time)
* Autologin only: same as described above, killed after 20 seconds
* Plymouth + Autologin: every time I tried this combination, I got different effects, but it never worked as it should (although some of them are probably unrelated to this issue)
    * Login loop, but after 3-4 tries it freezes for ~20-30 seconds, successfully logs afterward in but with gnome extensions disabled
    * Login freezes, does not recover and must reboot
    * Login freezes, pressing the power button returns to login, login works afterwards
    * At some point gnome also started in x11 mode

However I'm not really competent enough on how the whole process works to provide more detailed debugging here, but the workaround described here https://github.com/NixOS/nixpkgs/issues/103746#issuecomment-945091229 "worked" in all 3 cases for me, which made me think that they are related.
