From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: parole: "The stream is taking too much time to load"
Date: Wed, 17 Apr 2024 03:17:43 +0000
Message-ID: <304308.c2060271126@nixpkgs.nixlore.dev>
In-Reply-To: <304308@nixpkgs.nixlore.dev>
References: <304308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304308#issuecomment-2060271126
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, so [the bisect](https://github.com/NixOS/nixpkgs/issues/304308#issuecomment-2059006291) probably explains why `xdg-screensaver` crashes the same time as soon as I try to play some video with parole

https://github.com/NixOS/nixpkgs/assets/20080233/e849e6ec-1370-4d81-bb6d-b55e11d4b818

I tried plain `bash -x /run/current-system/sw/bin/xdg-screensaver resume <id>` and here are the outputs:
```
+ export PERL5LIB=/nix/store/0c4dmiylwy3z6ca0dq413759z33ysfqh-perl5.38.2-Net-DBus-1.2.0/lib/perl5/site_perl:/nix/store/dc67y0n5p3yhvyga267rwg1v12wx2iqv-perl5.38.2-XML-Twig-3.52/lib/perl5/sit
e_perl:/nix/store/3mdd4yagk64hkl1r95xbc07312b7n3cn-perl5.38.2-XML-Parser-2.46/lib/perl5/site_perl:/nix/store/hmap42md266vgkwhznh8v5l2gd9qxmnq-perl5.38.2-X11-Protocol-0.56/lib/perl5/site_perl
+ PERL5LIB=/nix/store/0c4dmiylwy3z6ca0dq413759z33ysfqh-perl5.38.2-Net-DBus-1.2.0/lib/perl5/site_perl:/nix/store/dc67y0n5p3yhvyga267rwg1v12wx2iqv-perl5.38.2-XML-Twig-3.52/lib/perl5/site_perl:
/nix/store/3mdd4yagk64hkl1r95xbc07312b7n3cn-perl5.38.2-XML-Parser-2.46/lib/perl5/site_perl:/nix/store/hmap42md266vgkwhznh8v5l2gd9qxmnq-perl5.38.2-X11-Protocol-0.56/lib/perl5/site_perl
+ export PATH=/home/bobby285271/.local/bin:/home/bobby285271/.local/bin:/home/bobby285271/.local/bin:/home/bobby285271/bin:/home/bobby285271/.local/bin:/run/wrappers/bin:/home/bobby285271/.l
ocal/share/flatpak/exports/bin:/var/lib/flatpak/exports/bin:/home/bobby285271/.nix-profile/bin:/nix/profile/bin:/home/bobby285271/.local/state/nix/profile/bin:/etc/profiles/per-user/bobby285
271/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/nix/store/ifzwv2xqwdnv1gz87rxkizi67py5p3vj-coreutils-9.4/bin
+ PATH=/home/bobby285271/.local/bin:/home/bobby285271/.local/bin:/home/bobby285271/.local/bin:/home/bobby285271/bin:/home/bobby285271/.local/bin:/run/wrappers/bin:/home/bobby285271/.local/sh
are/flatpak/exports/bin:/var/lib/flatpak/exports/bin:/home/bobby285271/.nix-profile/bin:/nix/profile/bin:/home/bobby285271/.local/state/nix/profile/bin:/etc/profiles/per-user/bobby285271/bin
:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/nix/store/ifzwv2xqwdnv1gz87rxkizi67py5p3vj-coreutils-9.4/bin
+ check_common_commands resume 67108871
+ '[' 2 -gt 0 ']'
+ parm=resume
+ shift
+ case "$parm" in
+ '[' 1 -gt 0 ']'
+ parm=67108871
+ shift
+ case "$parm" in
+ '[' 0 -gt 0 ']'
+ '[' -z '' ']'
+ unset XDG_UTILS_DEBUG_LEVEL
+ '[' 0 -lt 1 ']'
+ xdg_redirect_output=' > /dev/null 2> /dev/null'
+ /nix/store/ifzwv2xqwdnv1gz87rxkizi67py5p3vj-coreutils-9.4/bin/mv -T ... ...
+ /nix/store/avqi5nnx7qydr078ssgifc2hgzqipqgx-gnugrep-3.11/bin/grep '\.\.\.'
+ DEBUG 1 'mv -T available'
+ '[' -z '' ']'
+ return 0
+ MV='mv -T'
++ echo :0.0
++ /nix/store/237dff1igc3v09p9r23a37yw8dr04bv6-gnused-4.9/bin/sed s/:/-/g
+ screensaver_file=/tmp/xdg-screensaver-bobby285271--0.0
++ command -v /nix/store/8l572fp5svwp2x1izz2avji8l0ysxkq4-procmail-3.24/bin/lockfile
+ lockfile_command=/nix/store/8l572fp5svwp2x1izz2avji8l0ysxkq4-procmail-3.24/bin/lockfile
++ command -v xprop
+ XPROP=/run/current-system/sw/bin/xprop
+ '[' xresume '!=' x ']'
+ action=
+ window_id=
+ case $1 in
+ action=resume
+ shift
+ '[' -z 67108871 ']'
+ window_id=67108871
+ check_window_id
+ '[' -z /run/current-system/sw/bin/xprop ']'
+ DEBUG 2 'Running /run/current-system/sw/bin/xprop -id 67108871'
+ '[' -z '' ']'
+ return 0
+ /run/current-system/sw/bin/xprop -id 67108871
+ DEBUG 3 Window 67108871 exists
+ '[' -z '' ']'
+ return 0
+ detectDE
+ unset GREP_OPTIONS
+ '[' -n XFCE ']'
+ case "${XDG_CURRENT_DESKTOP}" in
+ DE=xfce
+ '[' -z xfce ']'
+ '[' -z xfce ']'
+ '[' -z xfce ']'
+ '[' xxfce = xgnome ']'
+ '[' -f /run/user/1000/flatpak-info ']'
+ xscreensaver-command -version
+ /nix/store/avqi5nnx7qydr078ssgifc2hgzqipqgx-gnugrep-3.11/bin/grep XScreenSaver
+ /nix/store/97vmhshyk6k22zyn31jzzcsrrrk83g6h-dbus-1.14.10/bin/dbus-send --print-reply --dest=org.freedesktop.DBus /org/freedesktop/DBus org.freedesktop.DBus.GetNameOwner string:org.gnome.Sc
reenSaver
+ /nix/store/97vmhshyk6k22zyn31jzzcsrrrk83g6h-dbus-1.14.10/bin/dbus-send --print-reply --dest=org.freedesktop.DBus /org/freedesktop/DBus org.freedesktop.DBus.GetNameOwner string:org.mate.Scr
eenSaver
+ /nix/store/97vmhshyk6k22zyn31jzzcsrrrk83g6h-dbus-1.14.10/bin/dbus-send --print-reply --dest=org.freedesktop.DBus /org/freedesktop/DBus org.freedesktop.DBus.GetNameOwner string:org.cinnamon
.ScreenSaver
+ xautolock -enable
+ '[' resume = resume ']'
+ do_resume
+ lockfile
+ '[' -n lockfile ']'
+ lockfile -1 -l 10 -s 3 /tmp/xdg-screensaver-bobby285271--0.0.lock
+ '[' -n lockfile ']'
+ lockfile -1 -l 10 -s 3 /tmp/xdg-screensaver-bobby285271--0.0.lock
+ '[' -n lockfile ']'
+ lockfile -1 -l 10 -s 3 /tmp/xdg-screensaver-bobby285271--0.0.lock
+ '[' -n lockfile ']'
+ lockfile -1 -l 10 -s 3 /tmp/xdg-screensaver-bobby285271--0.0.lock
+ '[' -n lockfile ']'
+ lockfile -1 -l 10 -s 3 /tmp/xdg-screensaver-bobby285271--0.0.lock
+ '[' -n lockfile ']'
+ lockfile -1 -l 10 -s 3 /tmp/xdg-screensaver-bobby285271--0.0.lock
+ '[' -n lockfile ']'
+ lockfile -1 -l 10 -s 3 /tmp/xdg-screensaver-bobby285271--0.0.lock
+ '[' -n lockfile ']'
+ lockfile -1 -l 10 -s 3 /tmp/xdg-screensaver-bobby285271--0.0.lock
+ '[' -n lockfile ']'
+ lockfile -1 -l 10 -s 3 /tmp/xdg-screensaver-bobby285271--0.0.lock
+ '[' -n lockfile ']'
+ lockfile -1 -l 10 -s 3 /tmp/xdg-screensaver-bobby285271--0.0.lock
+ '[' -n lockfile ']'
```
After many
```
+ '[' -n lockfile ']'
+ lockfile -1 -l 10 -s 3 /tmp/xdg-screensaver-bobby285271--0.0.lock
```
it crashes in the end
