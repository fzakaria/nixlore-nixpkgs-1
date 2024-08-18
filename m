From: "benhiemer" <benhiemer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/journald-gateway: remove assertion making system and user args truly optional
Date: Sun, 18 Aug 2024 11:54:41 +0000
Message-ID: <328645.c2295234402@nixpkgs.nixlore.dev>
In-Reply-To: <328645@nixpkgs.nixlore.dev>
References: <328645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328645#issuecomment-2295234402
X-GitHub-Login: benhiemer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your feedback, you are absolutely right! We should understand what is going on here. Unfortunately, the documentations of journalctl and systemd-journal-gatewayd are not detailed enough. So I checked the systemd code and I think I understand it now:

- the `--user` parameter makes sure journal files with the prefix "user-<user id>" are taken [into account](https://github.com/systemd/systemd/blob/main/src/libsystemd/sd-journal/sd-journal.c#L1534)
- the `--system` parameter makes sure journal files with the prefix "system" are taken [into account](https://github.com/systemd/systemd/blob/main/src/libsystemd/sd-journal/sd-journal.c#L1550)
- => if both are disabled, no prefix [is checked](https://github.com/systemd/systemd/blob/main/src/libsystemd/sd-journal/sd-journal.c#L1531)
- the `--merge` parameter extends the directories to be considered by ["/var/log/journal/remote"](https://github.com/systemd/systemd/blob/main/src/libsystemd/sd-journal/sd-journal.c#L2220)

This explains my observations. By default, remote journal files are named `remote-<hostname>.journal`. Using the `system/user` parameter at the same time as the `merge` parameter, the remote journal directory is considered, but the files are filtered out for not having the correct prefix. If you use the default setting, the parameters seems to be mutually exclusive. But you can freely name your remote journal files and if someone uses the prefixes mentioned above for the remote journal files, a combination of `system/user` and `merge` could make sense again.

Is this enough explanation for you to see the effects? Thanks again for the impulse to dig deeper.

In my opinion, making this assertion, this nix-module tries to be smarter than the systemd-journal-gatewayd service itself. If the input parameters are checked more strictly than the service authors do, we should have a reason for that. Currently, I cannot see this reason, but I would be very happy if someone can explain it to me.
