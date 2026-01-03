From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration-ng: failed to restart sysinit-reactivation.target
Date: Sat, 03 Jan 2026 15:34:42 +0000
Message-ID: <378535.c3707136590@nixpkgs.nixlore.dev>
In-Reply-To: <378535@nixpkgs.nixlore.dev>
References: <378535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378535#issuecomment-3707136590
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I suspected, seems like the problem is that `switch-to-configuration-ng` is assuming systemd has finished reloading sooner than it actually has. I've added extra debugging with a patch (https://github.com/diogotcorreia/dotfiles/commit/6d342069434b019e6a18944b0f3f454b64e11622) and this was the output last night:
```
Jan 03 04:35:08 hera nixos[504709]: old reload status: false
Jan 03 04:35:08 hera systemd[1]: Reload requested from client PID 504709 ('.switch-to-conf') (unit nixos-rebuild-switch-to-configuration.service)...
Jan 03 04:35:08 hera systemd[1]: Reloading...
Jan 03 04:35:08 hera systemd-timesyncd[1583]: Contacted time server [2606:4700:f1::123]:123 (2.nixos.pool.ntp.org).
Jan 03 04:35:08 hera systemd-fstab-generator[505405]: '//192.168.1.4/video' is not a device path, ignoring x-systemd.device-timeout= option.
Jan 03 04:35:09 hera fwupdmgr[505312]: Idle…: 0%
Jan 03 04:35:09 hera fwupdmgr[505312]: Metadata is up to date; use --force to refresh again.
Jan 03 04:35:18 hera nixos[504709]: waiting for systemd reload to finish
Jan 03 04:35:18 hera nixos[504709]: reload status: true
Jan 03 04:35:18 hera nixos[504709]: systemd has reloaded
Jan 03 04:35:18 hera nixos-upgrade-start[504709]: restarting sysinit-reactivation.target
Jan 03 04:35:18 hera systemd-fstab-generator[505405]: '192.168.1.4:/volume1/hera' is not a device path, ignoring x-systemd.device-timeout= option.
Jan 03 04:35:28 hera nixos-upgrade-start[504709]: Failed to restart sysinit-reactivation.target: Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.
Jan 03 04:35:29 hera systemd[1]: Reloading finished in 20597 ms.
```

`switch-to-configuration-ng` thinks systemd has finished reloading at 04:35:18, while it only finishes at 04:35:29 (11 seconds later).
