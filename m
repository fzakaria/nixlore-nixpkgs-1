From: "dmyTRUEk" <dmyTRUEk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM crashes to tty after quick login
Date: Sun, 03 Mar 2024 22:31:50 +0000
Message-ID: <292980.c1975380961@nixpkgs.nixlore.dev>
In-Reply-To: <292980@nixpkgs.nixlore.dev>
References: <292980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292980#issuecomment-1975380961
X-GitHub-Login: dmyTRUEk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After more testing with SDDM/GDM + Sway/Xfce here is what i found out:

Slow login is always ok.

However **quick** login gives different outcome for any of the combination:
- SDDM+Sway - described above (1)
- SDDM+Xfce - strangely setting `defaultSession="xfce";` had no effect (2), and default session was Sway. Disabling `sddm.wayland.enable=true` also didn't changed this. Disabling Sway and quick logging in gives ok result (no bugs). But there is also some other bug in this configuration: turning off or restarting laptop bugs/freezes out xfce for 5-20 seconds (but seconds in clock still normally changing, so it's not completely freezes) and then freezes totally (even seconds in the clock) for about 5-10 seconds and only then "kernel/systemd/tty logs(?)" appears and then they run stop job (probably for xfce) (3).
- GDM+Sway - also crashes (4), but not into the tty, GDM appears again
- GDM+Xfce - just black screen (5), can't even switch to tty

(2) - as i figured out, defaultSession just doesn't work, sddm just remembers last selected session.
(?) - im not sure how they called, but the logs that you see before any Display Manager and after you pressed shutdown/reboot in DE/WM.

Conclusion:
- at least 3 bugs involving SDDM
- and 5 bugs totally

So there is whole bunch of bugs, and i'm not even sure if/how they are related and would could be the cause.

If you have any ideas, please let me know, i'll be glad to help resolve this "mystery".
