From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [nixos] Blank screen and unresponsive laptop after resume; i5-1145G7/TigerLake-LP GT2
Date: Mon, 26 Feb 2024 15:15:42 +0000
Message-ID: <291588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291588
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I do a ``systemctl suspend`` on my laptop, the system appears to successfully suspend, but when I try to resume it, the screen stays blank, my speaker/mic mute lights turn on on my keyboard and the machine becomes completely unresponsive.
This is not an issue on other distros - I have booted into the latest fedora and ubuntu live ISOs and they are able to suspend and resume completely fine on this laptop.
This is also not an issue on my desktop computer (also on nixos).

### Steps To Reproduce
Steps to reproduce the behavior:
1. ``systemctl suspend``
2. press power button to wake system after is has suspended / lift lid.
3. blank screen/unresponsive and must hard reboot.

### Expected behavior
It should be able to resume normally as on other distros.

### Screenshots
blank screen

### Additional context
  Journalctl after initiating a suspend
```
Feb 26 14:43:24 nixowos-laptop systemd-logind[1169]: The system will suspend now!
Feb 26 14:43:24 nixowos-laptop polkitd[1867]: Unregistered Authentication Agent for unix-process:10889:69458 (system bus name :1.74, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_GB.UTF>
Feb 26 14:43:24 nixowos-laptop dbus-daemon[992]: [system] Activating via systemd: service name='org.freedesktop.nm_dispatcher' unit='dbus-org.freedesktop.nm-dispatcher.service' requested by ':1.7' (uid=0 pid=12>
Feb 26 14:43:24 nixowos-laptop systemd[1]: Starting Network Manager Script Dispatcher Service...
Feb 26 14:43:24 nixowos-laptop dbus-daemon[992]: [system] Successfully activated service 'org.freedesktop.nm_dispatcher'
Feb 26 14:43:24 nixowos-laptop systemd[1]: Started Network Manager Script Dispatcher Service.
Feb 26 14:43:24 nixowos-laptop kernel: wlp0s20f3: deauthenticating from 84:23:88:38:71:ac by local choice (Reason: 3=DEAUTH_LEAVING)
Feb 26 14:43:24 nixowos-laptop wpa_supplicant[1503]: wlp0s20f3: CTRL-EVENT-DISCONNECTED bssid=84:23:88:38:71:ac reason=3 locally_generated=1
Feb 26 14:43:24 nixowos-laptop wpa_supplicant[1503]: wlp0s20f3: CTRL-EVENT-DSCP-POLICY clear_all
Feb 26 14:43:24 nixowos-laptop systemd[1]: Stopped target Host and Network Name Lookups.
Feb 26 14:43:24 nixowos-laptop systemd[1]: Stopping Host and Network Name Lookups...
Feb 26 14:43:24 nixowos-laptop systemd[1]: Stopped target User and Group Name Lookups.
Feb 26 14:43:24 nixowos-laptop systemd[1]: Stopping User and Group Name Lookups...
Feb 26 14:43:24 nixowos-laptop systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
Feb 26 14:43:24 nixowos-laptop systemd[1]: nscd.service: Deactivated successfully.
Feb 26 14:43:24 nixowos-laptop systemd[1]: Stopped Name Service Cache Daemon (nsncd).
Feb 26 14:43:24 nixowos-laptop systemd[1]: nscd.service: Consumed 299ms CPU time, 3.4M memory peak, 0B memory swap peak, received 242B IP traffic, sent 154B IP traffic.
Feb 26 14:43:24 nixowos-laptop systemd[1]: Starting Name Service Cache Daemon (nsncd)...
Feb 26 14:43:24 nixowos-laptop nsncd[10994]: Feb 26 14:43:24.801 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 3s }, path: "/var/run/nscd/socket"
Feb 26 14:43:24 nixowos-laptop systemd[1]: Started Name Service Cache Daemon (nsncd).
Feb 26 14:43:24 nixowos-laptop systemd[1]: Reached target Host and Network Name Lookups.
Feb 26 14:43:24 nixowos-laptop systemd[1]: Reached target User and Group Name Lookups.
Feb 26 14:43:24 nixowos-laptop wpa_supplicant[1503]: p2p-dev-wlp0s20: CTRL-EVENT-DSCP-POLICY clear_all
Feb 26 14:43:24 nixowos-laptop wpa_supplicant[1503]: p2p-dev-wlp0s20: CTRL-EVENT-DSCP-POLICY clear_all
Feb 26 14:43:24 nixowos-laptop wpa_supplicant[1503]: nl80211: deinit ifname=p2p-dev-wlp0s20 disabled_11b_rates=0
Feb 26 14:43:24 nixowos-laptop systemd[1]: Starting Pre-Sleep Actions...
Feb 26 14:43:24 nixowos-laptop systemd[1]: pre-sleep.service: Deactivated successfully.
Feb 26 14:43:24 nixowos-laptop wpa_supplicant[1503]: wlp0s20f3: CTRL-EVENT-DSCP-POLICY clear_all
Feb 26 14:43:24 nixowos-laptop systemd[1]: Finished Pre-Sleep Actions.
Feb 26 14:43:24 nixowos-laptop systemd[1]: Reached target Sleep.
Feb 26 14:43:24 nixowos-laptop systemd[1]: Starting System Suspend...
Feb 26 14:43:24 nixowos-laptop wpa_supplicant[1503]: wlp0s20f3: CTRL-EVENT-DSCP-POLICY clear_all
Feb 26 14:43:24 nixowos-laptop wpa_supplicant[1503]: nl80211: deinit ifname=wlp0s20f3 disabled_11b_rates=0
```
I can't get any logs of what is happening when it is resuming, since the resume appears to halt before logging starts. ``journalctl -b-1`` shows me up to the above, while ``journalctl -b`` only shows the current clean boot.

[Hardware probe of the laptop that is having this issue](https://linux-hardware.org/?probe=848c852446)

[The nixos hardware config for the laptop](https://github.com/philipwilk/nixconf/blob/main/workstations/infra/nixowos-laptop/hardware-configuration.nix)

Only notable thing I can think of I suppose is that I have encrypted root and swap I guess?
Also, hibernate works completely fine.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.5, NixOS, 24.05 (Uakari), 24.05.20240221.0e74ca9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/bjjfp9f2342bim734yyy498gvwxi301i-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291588
