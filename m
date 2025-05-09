From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] gnome48Extensions: init
Date: Fri, 09 May 2025 11:57:02 +0000
Message-ID: <403591.c2866268662@nixpkgs.nixlore.dev>
In-Reply-To: <403591@nixpkgs.nixlore.dev>
References: <403591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403591#issuecomment-2866268662
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built a GNOME VM with `gnomeExtensions.gtk4-desktop-icons-ng-ding` installed and do not see the assertions above, the icons appear on the desktop after enabling the extension.

However, there were some more missing programs, I patched them.

Additionally, some component crashes due to libsoup conflict but this also does not appear to have an effect on the icons:

Details
```
May 09 11:40:31 nixos .gnome-shell-wr[1676]: Launching Adw-DING process
May 09 11:40:31 nixos .gnome-shell-wr[1676]: Adw-DING enabled.
May 09 11:40:31 nixos .gnome-shell-wr[1676]: com.desktop.dingextension DBus Name Acquired
May 09 11:40:32 nixos .gnome-shell-wr[1676]: Adw-DING: (gjs:2268): Gjs-Console-CRITICAL **: 11:40:32.145: Install Poppler for proper fallback pdf thumbnailing 
May 09 11:40:32 nixos .gnome-shell-wr[1676]: Adw-DING:  Error: Requiring Poppler, version none: Typelib file for namespace 'Poppler' (any version) not found
May 09 11:40:32 nixos .gnome-shell-wr[1676]: Adw-DING: Gjs-Console-Message: 11:40:32.280: Local install detected, updating icon cache...
May 09 11:40:32 nixos dbus-daemon[1580]: [session uid=1000 pid=1580] Activating service name='org.gnome.Nautilus' requested by ':1.84' (uid=1000 pid=2268 comm="/nix/store/xb548l4yc5sanaqpv3zm3j815dy4a36d-gjs-1." label="kernel")
May 09 11:40:32 nixos .nautilus-wrapp[2281]: Connecting to org.freedesktop.Tracker3.Miner.Files
May 09 11:40:32 nixos dbus-daemon[1580]: [session uid=1000 pid=1580] Successfully activated service 'org.gnome.Nautilus'
May 09 11:40:32 nixos dbus-daemon[1580]: [session uid=1000 pid=1580] Activating service name='org.gnome.NautilusPreviewer' requested by ':1.84' (uid=1000 pid=2268 comm="/nix/store/xb548l4yc5sanaqpv3zm3j815dy4a36d-gjs-1." label="kernel")
May 09 11:40:32 nixos dbus-daemon[1580]: [session uid=1000 pid=1580] Activating service name='org.gnome.ArchiveManager1' requested by ':1.84' (uid=1000 pid=2268 comm="/nix/store/xb548l4yc5sanaqpv3zm3j815dy4a36d-gjs-1." label="kernel")
May 09 11:40:32 nixos .gnome-shell-wr[1676]: Adw-DING: Gjs-Console-Message: 11:40:32.626: System supports accent colors
May 09 11:40:32 nixos .gnome-shell-wr[1676]: Adw-DING: (gjs:2268): Gjs-Console-CRITICAL **: 11:40:32.816: Desktop directory does not exist
May 09 11:40:32 nixos dbus-daemon[1580]: [session uid=1000 pid=1580] Activating via systemd: service name='org.freedesktop.Tracker3.Miner.Files' unit='localsearch-3.service' requested by ':1.85' (uid=1000 pid=2281 comm="/nix/store/73da2nfarhd0fxsvf85jrslx5fz1h5pm-nautil" label="kernel")
May 09 11:40:32 nixos dbus-daemon[1580]: [session uid=1000 pid=1580] Successfully activated service 'org.gnome.ArchiveManager1'
May 09 11:40:32 nixos systemd[1571]: Created slice User Background Tasks Slice.
░░ Subject: A start job for unit UNIT has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit UNIT has finished successfully.
░░ 
░░ The job identifier is 434.
May 09 11:40:32 nixos systemd[1571]: Starting Tracker file system data miner...
░░ Subject: A start job for unit UNIT has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit UNIT has begun execution.
░░ 
░░ The job identifier is 421.
May 09 11:40:33 nixos .gnome-shell-wr[1676]: Adw-DING: Gjs-Console-Message: 11:40:33.712: Updated: com.desktop.ding.desktop
May 09 11:40:33 nixos .gnome-shell-wr[1676]: Adw-DING: Gjs-Console-Message: 11:40:33.798: Updated desktop database
May 09 11:40:33 nixos .gnome-shell-wr[1676]: Making Wayland window type Desktop
May 09 11:40:34 nixos gst-plugin-scan[2327]: libsoup3 symbols detected. Using libsoup2 and libsoup3 in the same process is not supported.
May 09 11:40:34 nixos kernel: traps: gst-plugin-scan[2327] trap int3 ip:7f453cb01a0f sp:7ffc14abdb50 error:0 in libglib-2.0.so.0.8200.5[6ba0f,7f453cab9000+a3000]
May 09 11:40:34 nixos systemd-coredump[2335]: Process 2327 (gst-plugin-scan) of user 1000 terminated abnormally with signal 5/TRAP, processing...
```
