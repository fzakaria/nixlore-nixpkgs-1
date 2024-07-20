From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: add option to inhibit going to sleep
Date: Sat, 20 Jul 2024 07:51:07 +0000
Message-ID: <296691.c2241014504@nixpkgs.nixlore.dev>
In-Reply-To: <296691@nixpkgs.nixlore.dev>
References: <296691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296691#issuecomment-2241014504
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, after some debugging I found the cause of the exit 1 output...
It's the output of `systemd-inhibit`.
The `initialize` option does a `resticCmd snapshot || resticCmd init` and as the first command fails if the repo is not initialized, the systemd-inhibit version fails verbosely than the version without.
I could leave it as is or alter `resticCmd snapshot || resticCmd init` to `resticCmd snapshot ${lib.optionalString backup.inhibit "2> /dev/null"} || resticCmd init`.
What do you think?

```
$ RESTIC_REPOSITORY=/none/restic-backup-inhibit-test systemd-inhibit /nix/store/0lvsqlp1n5c0mckcglfbxih43x0amysi-restic-0.16.4/bin/restic snapshots                                                       [9:43:52]
Fatal: unable to open config file: stat /none/restic-backup-inhibit-test/config: no such file or directory
Is there a repository at the following location?
/none/restic-backup-inhibit-test
/nix/store/0lvsqlp1n5c0mckcglfbxih43x0amysi-restic-0.16.4/bin/restic failed with exit status 1.
[1]    2674739 exit 1     RESTIC_REPOSITORY=/none/restic-backup-inhibit-test systemd-inhibit  snapshots
$ RESTIC_REPOSITORY=/none/restic-backup-inhibit-test /nix/store/0lvsqlp1n5c0mckcglfbxih43x0amysi-restic-0.16.4/bin/restic snapshots                                                                       [9:43:54]
Fatal: unable to open config file: stat /none/restic-backup-inhibit-test/config: no such file or directory
Is there a repository at the following location?
/none/restic-backup-inhibit-test
[1]    2674760 exit 1     RESTIC_REPOSITORY=/none/restic-backup-inhibit-test  snapshots
```

![image](https://github.com/user-attachments/assets/4a54ebfb-045e-480c-8df8-65212b46f7f9)
