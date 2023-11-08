From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fwupd: make auto-refresh run (and work)
Date: Wed, 08 Nov 2023 15:50:19 +0000
Message-ID: <261993.c1802167549@nixpkgs.nixlore.dev>
In-Reply-To: <261993@nixpkgs.nixlore.dev>
References: <261993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261993#issuecomment-1802167549
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, I thought that this was the problem when I ran the command as `root`.
However, it seems to be run as the `fwupd-refresh` user.
When I try this, it fails with exit code 1:
```
[root@tuxedo:~]# sudo -u fwupd-refresh /nix/store/i5zibv8lxbb2br78kd3dphdmnlp84a9b-fwupd-1.9.6/bin/fwupdmgr refresh
doas: unknown user

[root@tuxedo:~]# echo $?
1
```

These are the logs from `systemd`:
```
Nov 08 16:44:58 tuxedo systemd[1]: Starting Refresh fwupd metadata and update motd...
Nov 08 16:44:58 tuxedo systemd[1]: fwupd-refresh.service: Main process exited, code=exited, status=1/FAILURE
Nov 08 16:44:58 tuxedo systemd[1]: fwupd-refresh.service: Failed with result 'exit-code'.
Nov 08 16:44:58 tuxedo systemd[1]: Failed to start Refresh fwupd metadata and update motd.
```
