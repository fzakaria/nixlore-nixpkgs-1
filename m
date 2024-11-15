From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM + GNOME crashes after 20 seconds with autologin, systemd initrd, and plymouth enabled.
Date: Fri, 15 Nov 2024 06:42:23 +0000
Message-ID: <309190.c2478072234@nixpkgs.nixlore.dev>
In-Reply-To: <309190@nixpkgs.nixlore.dev>
References: <309190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309190#issuecomment-2478072234
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Frontear Has a setup where getty kills GNOME on autologin promptly with scripted initrd in the GNOME ISO. It's a similar issue, in that problems are caused by getty killing GNOME, but with very different symptoms. 1) It's killed promptly, not after 20sec, and 2) GNOME restarts in x11 mode. I *think* 2 happens because GDM is trying to be smart and fallback to x11 if wayland immediately dies. Not sure. But I have no idea why `getty@tty1` starts immediately in this config.
