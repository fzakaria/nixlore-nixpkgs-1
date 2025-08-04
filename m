From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: heroic: winetricks GUI does not open
Date: Mon, 04 Aug 2025 12:43:04 +0000
Message-ID: <423767.c3150516428@nixpkgs.nixlore.dev>
In-Reply-To: <423767@nixpkgs.nixlore.dev>
References: <423767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423767#issuecomment-3150516428
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somewhat fixed by https://github.com/NixOS/nixpkgs/pull/428815 (I'm assuming). Now the opposite happens; with umu disabled, winetricks GUI doesn't show.  I see winetricks can't find `cabextract`. Is the expectation to add it to Steam's `extraPkgs`?

umu disabled log: (GUI doesn't show)

```
cabextract not installed! Winetricks might fail to install some packages or even open

Executing cd /home/keenan/.config/heroic/tools

Done

Done

cabextract not installed! Winetricks might fail to install some packages or even open

Executing cd /home/keenan/.config/heroic/tools

winetricks GUI enabled, using kdialog 25.04.3

cabextract not installed! Winetricks might fail to install some packages or even open

Executing cd /home/keenan/.config/heroic/tools

winetricks GUI enabled, using kdialog 25.04.3

Using winetricks 20250102-next - sha256sum: e27fccf48bdf3b6c343747c5d494d9f3c3eaf3d57212cf3c3433d17cd984f26e with wine-10.0 (Staging) and WINEARCH=win64

Done
```

umu enabled log: (GUI shows)

```
1889957442
cabextract not installed! Winetricks might fail to install some packages or even open

INFO: umu-launcher version 1.2.9 (3.13.5 (main, Jun 11 2025, 15:36:57) [GCC 14.3.0])

INFO: steamrt3 updates disabled, skipping

pressure-vessel-wrap[453461]: W: Found more than one possible libdrm data directory from provider

pressure-vessel-wrap[453461]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[453461]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[453461]: W: Found more than one possible drirc.d data directory from provider

/nix/store/58bahh15x2zf28qb9adpnjdn3lrrzc5z-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: undefined symbol: g_assertion_message_cmpint
Failed to load module: /nix/store/58bahh15x2zf28qb9adpnjdn3lrrzc5z-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so

pv-adverb[453592]: W: Cannot run /sbin/ldconfig: Failed to execute child process “/sbin/ldconfig” (Too many levels of symbolic links)
pv-adverb[453592]: W: Recovering by keeping our previous LD_LIBRARY_PATH

cabextract not installed! Winetricks might fail to install some packages or even open

INFO: umu-launcher version 1.2.9 (3.13.5 (main, Jun 11 2025, 15:36:57) [GCC 14.3.0])

INFO: steamrt3 updates disabled, skipping

pressure-vessel-wrap[453461]: W: Found more than one possible libdrm data directory from provider

pressure-vessel-wrap[453461]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[453461]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[453461]: W: Found more than one possible drirc.d data directory from provider

/nix/store/58bahh15x2zf28qb9adpnjdn3lrrzc5z-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: undefined symbol: g_assertion_message_cmpint
Failed to load module: /nix/store/58bahh15x2zf28qb9adpnjdn3lrrzc5z-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so

pv-adverb[453592]: W: Cannot run /sbin/ldconfig: Failed to execute child process “/sbin/ldconfig” (Too many levels of symbolic links)
pv-adverb[453592]: W: Recovering by keeping our previous LD_LIBRARY_PATH

ProtonFixes[453627] WARN: [CONFIG]: Parent directory "/home/keenan/.config/protonfixes" does not exist. Abort.

ProtonFixes[453627] INFO: Running winetricks verbs in prefix: dlls list

Done

cabextract not installed! Winetricks might fail to install some packages or even open

INFO: umu-launcher version 1.2.9 (3.13.5 (main, Jun 11 2025, 15:36:57) [GCC 14.3.0])

INFO: steamrt3 updates disabled, skipping

pressure-vessel-wrap[455360]: W: Found more than one possible libdrm data directory from provider

pressure-vessel-wrap[455360]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[455360]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[455360]: W: Found more than one possible drirc.d data directory from provider

/nix/store/58bahh15x2zf28qb9adpnjdn3lrrzc5z-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: undefined symbol: g_assertion_message_cmpint
Failed to load module: /nix/store/58bahh15x2zf28qb9adpnjdn3lrrzc5z-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so

pv-adverb[455495]: W: Cannot run /sbin/ldconfig: Failed to execute child process “/sbin/ldconfig” (Too many levels of symbolic links)
pv-adverb[455495]: W: Recovering by keeping our previous LD_LIBRARY_PATH

ProtonFixes[455543] WARN: [CONFIG]: Parent directory "/home/keenan/.config/protonfixes" does not exist. Abort.

ProtonFixes[455543] INFO: Running winetricks verbs in prefix: fonts list

Done

cabextract not installed! Winetricks might fail to install some packages or even open

INFO: umu-launcher version 1.2.9 (3.13.5 (main, Jun 11 2025, 15:36:57) [GCC 14.3.0])

INFO: steamrt3 updates disabled, skipping

pressure-vessel-wrap[456368]: W: Found more than one possible libdrm data directory from provider

pressure-vessel-wrap[456368]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[456368]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[456368]: W: Found more than one possible drirc.d data directory from provider

/nix/store/58bahh15x2zf28qb9adpnjdn3lrrzc5z-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: undefined symbol: g_assertion_message_cmpint
Failed to load module: /nix/store/58bahh15x2zf28qb9adpnjdn3lrrzc5z-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so

pv-adverb[456523]: W: Cannot run /sbin/ldconfig: Failed to execute child process “/sbin/ldconfig” (Too many levels of symbolic links)
pv-adverb[456523]: W: Recovering by keeping our previous LD_LIBRARY_PATH

ProtonFixes[456565] WARN: [CONFIG]: Parent directory "/home/keenan/.config/protonfixes" does not exist. Abort.

ProtonFixes[456565] INFO: Running protonfixes on "GE-Proton10-10", build at 2025-07-19 04:57:28+00:00.
ProtonFixes[456565] INFO: Running checks

ProtonFixes[456565] INFO: All checks successful

ProtonFixes[456565] WARN: Game title not found in CSV

ProtonFixes[456565] INFO: Non-steam game UNKNOWN (winetricks-gui)
ProtonFixes[456565] INFO: No store specified, using UMU database

ProtonFixes[456565] INFO: Using global defaults for UNKNOWN (winetricks-gui)

ProtonFixes[456565] INFO: Non-steam game UNKNOWN (winetricks-gui)
ProtonFixes[456565] INFO: No store specified, using UMU database

ProtonFixes[456565] INFO: Using global protonfix for UNKNOWN (winetricks-gui)
ProtonFixes[456565] INFO: Installing winetricks gui

ProtonFixes[456565] INFO: Using winetricks verb "gui"

Executing cd /nix/store/f45dsmvfw939vi1x9z6rayyklyh2z7y4-source/protonfixes/files/bin

------------------------------------------------------
winetricks latest version check update disabled
------------------------------------------------------

cabextract not installed! Winetricks might fail to install some packages or even open

INFO: umu-launcher version 1.2.9 (3.13.5 (main, Jun 11 2025, 15:36:57) [GCC 14.3.0])

INFO: steamrt3 updates disabled, skipping

pressure-vessel-wrap[456368]: W: Found more than one possible libdrm data directory from provider

pressure-vessel-wrap[456368]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[456368]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[456368]: W: Found more than one possible drirc.d data directory from provider

/nix/store/58bahh15x2zf28qb9adpnjdn3lrrzc5z-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: undefined symbol: g_assertion_message_cmpint
Failed to load module: /nix/store/58bahh15x2zf28qb9adpnjdn3lrrzc5z-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so

pv-adverb[456523]: W: Cannot run /sbin/ldconfig: Failed to execute child process “/sbin/ldconfig” (Too many levels of symbolic links)
pv-adverb[456523]: W: Recovering by keeping our previous LD_LIBRARY_PATH

ProtonFixes[456565] WARN: [CONFIG]: Parent directory "/home/keenan/.config/protonfixes" does not exist. Abort.

ProtonFixes[456565] INFO: Running protonfixes on "GE-Proton10-10", build at 2025-07-19 04:57:28+00:00.
ProtonFixes[456565] INFO: Running checks

ProtonFixes[456565] INFO: All checks successful

ProtonFixes[456565] WARN: Game title not found in CSV

ProtonFixes[456565] INFO: Non-steam game UNKNOWN (winetricks-gui)
ProtonFixes[456565] INFO: No store specified, using UMU database

ProtonFixes[456565] INFO: Using global defaults for UNKNOWN (winetricks-gui)

ProtonFixes[456565] INFO: Non-steam game UNKNOWN (winetricks-gui)
ProtonFixes[456565] INFO: No store specified, using UMU database

ProtonFixes[456565] INFO: Using global protonfix for UNKNOWN (winetricks-gui)
ProtonFixes[456565] INFO: Installing winetricks gui

ProtonFixes[456565] INFO: Using winetricks verb "gui"

Executing cd /nix/store/f45dsmvfw939vi1x9z6rayyklyh2z7y4-source/protonfixes/files/bin

------------------------------------------------------
winetricks latest version check update disabled
------------------------------------------------------

Using winetricks 20250102-next - sha256sum: d2cd2f6e68a1dd1384874d4637eecc4d6cd6fb7f283c471d6a14eacc8edeb8be with wine-10.0 (Staging) and WINEARCH=win64

cabextract not installed! Winetricks might fail to install some packages or even open

INFO: umu-launcher version 1.2.9 (3.13.5 (main, Jun 11 2025, 15:36:57) [GCC 14.3.0])

INFO: steamrt3 updates disabled, skipping

pressure-vessel-wrap[456368]: W: Found more than one possible libdrm data directory from provider

pressure-vessel-wrap[456368]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[456368]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[456368]: W: Found more than one possible drirc.d data directory from provider

/nix/store/58bahh15x2zf28qb9adpnjdn3lrrzc5z-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: undefined symbol: g_assertion_message_cmpint
Failed to load module: /nix/store/58bahh15x2zf28qb9adpnjdn3lrrzc5z-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so

pv-adverb[456523]: W: Cannot run /sbin/ldconfig: Failed to execute child process “/sbin/ldconfig” (Too many levels of symbolic links)
pv-adverb[456523]: W: Recovering by keeping our previous LD_LIBRARY_PATH

ProtonFixes[456565] WARN: [CONFIG]: Parent directory "/home/keenan/.config/protonfixes" does not exist. Abort.

ProtonFixes[456565] INFO: Running protonfixes on "GE-Proton10-10", build at 2025-07-19 04:57:28+00:00.
ProtonFixes[456565] INFO: Running checks

ProtonFixes[456565] INFO: All checks successful

ProtonFixes[456565] WARN: Game title not found in CSV

ProtonFixes[456565] INFO: Non-steam game UNKNOWN (winetricks-gui)
ProtonFixes[456565] INFO: No store specified, using UMU database

ProtonFixes[456565] INFO: Using global defaults for UNKNOWN (winetricks-gui)

ProtonFixes[456565] INFO: Non-steam game UNKNOWN (winetricks-gui)
ProtonFixes[456565] INFO: No store specified, using UMU database

ProtonFixes[456565] INFO: Using global protonfix for UNKNOWN (winetricks-gui)
ProtonFixes[456565] INFO: Installing winetricks gui

ProtonFixes[456565] INFO: Using winetricks verb "gui"

Executing cd /nix/store/f45dsmvfw939vi1x9z6rayyklyh2z7y4-source/protonfixes/files/bin

------------------------------------------------------
winetricks latest version check update disabled
------------------------------------------------------

Using winetricks 20250102-next - sha256sum: d2cd2f6e68a1dd1384874d4637eecc4d6cd6fb7f283c471d6a14eacc8edeb8be with wine-10.0 (Staging) and WINEARCH=win64

winetricks GUI enabled, using zenity 3.32.0
```
