From: "Mrmaxmeier" <Mrmaxmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [25.05] Alt+Arrow suddenly changes TTY
Date: Wed, 02 Sep 2026 13:37:51 +0000
Message-ID: <422331.c5510428213@nixpkgs.nixlore.dev>
In-Reply-To: <422331@nixpkgs.nixlore.dev>
References: <422331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422331#issuecomment-5510428213
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
I occasionally run into this issue (KDE + Wayland). Here's what happens on my system:

```console
$ journalctl -b -u systemd-logind -u getty@tty2
Aug 29 14:38:33 hyla systemd-logind[856]: New session '2' of user 'user' with class 'user' and type 'wayland'.
Aug 29 14:38:33 hyla systemd[1]: Started Getty on tty2.
Aug 29 14:38:34 hyla kwin_wayland[1715]: No backend specified, automatically choosing drm
```

`loginctl show-session 2` says `VTNr=2`, so `agetty` and `kwin_wayland` are both on tty2. The getty service receives my keystrokes and is confused:

```console
$ journalctl -b -u getty@tty2
Aug 29 14:39:16 hyla login[1684]: FAILED LOGIN (1) on '/dev/tty2' FOR 'UNKNOWN', Authentication failure
Aug 29 18:50:15 hyla agetty[4464]: tty2: invalid character 0xc in login name
Aug 29 18:50:29 hyla agetty[4485]: tty2: invalid character 0x1b in login name
Aug 31 14:32:56 hyla systemd[1]: getty@tty2.service: Scheduled restart job, restart counter is at 89.
Aug 31 14:33:22 hyla systemd[1]: getty@tty2.service: Start request repeated too quickly.
```

Previously, this didn't happen since LightDM defaulted to choosing tty7+ out of the "getty range" (NAutoVTs), but #428972 simplified/unified things and allows LightDM to pick tty2 in this case[^1].
Notably, logind tries to mitigate this situation by checking if a VT is used before spawning getty. While this is probably still racy, it seems to work with other display managers like GDM. For LightDM though, it fails because LightDM there seems to be a large window where it has "picked" a VT for the compositor but nobody actually holds a reference to it. That might also be a Wayland-only thing, I'm not sure.

I'll poke LightDM upstream about this, maybe they're open to a patch that keeps more fds around -- that seemed to work for me for now 🙃 

[^1]: Not sure what to make of the timelines here. This issue was opened before #428972 was merged, so there might be multiple possible root-causes or other changes I missed?
