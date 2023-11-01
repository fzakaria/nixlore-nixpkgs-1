From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restic: Service assumes --files-from is in use.
Date: Wed, 01 Nov 2023 17:26:50 +0000
Message-ID: <264696.c1789360610@nixpkgs.nixlore.dev>
In-Reply-To: <264696@nixpkgs.nixlore.dev>
References: <264696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264696#issuecomment-1789360610
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see. I'll send a fix in the evening. In the meantime, you can work
around the problem by setting `initialize = true;` (which does not change
anything if the repository already exists).

hughobrien ***@***.***> schrieb am Mi., 1. Nov. 2023, 15:08:

> The problematic section is unconditional so I do not believe the config
> matters. Nevertheless
>
>     restic.backups = {
>       "${hostName}" = {
>         paths = [ "/home/${user}" "/persist" ];
>         repository = "sftp:storage:restic-${hostName}";
>         passwordFile = "/persist/restic/storage-pass";
>         user = "root";
>         extraBackupArgs = [ "--verbose" "--compression=max" "--exclude-file=/persist/restic/storage-exclude" ];
>         extraOptions = [ "sftp.command='ssh storage -F /persist/restic/config -s sftp'" ];
>         pruneOpts = [ "--keep-daily 14" "--keep-weekly 12" "--keep-monthly 18" "--keep-yearly 100" ];
>         checkOpts = [ "--with-cache" ];
>         timerConfig = {
>           OnCalendar = "05:00";
>           RandomizedDelaySec = "30m";
>         };
>       };
>
>
> × restic-backups-fw.service
>      Loaded: loaded (/etc/systemd/system/restic-backups-fw.service; linked; preset: enabled)
>      Active: failed (Result: exit-code) since Wed 2023-11-01 05:28:29 EDT; 4h 38min ago
> TriggeredBy: ● restic-backups-fw.timer
>     Process: 136119 ExecStart=/nix/store/wigwy3s2kssq28z2nxjxyqc2yqd6ckvq-restic-0.16.1/bin/restic -o sftp.command=ssh storage -F /persist/restic/config -s sftp backup --verbose --compression=max --exclude-file=/persist/restic/storage-exclude --files-from=/run/restic-backups-fw/includes (code=exited, status=1/FAILURE)
>    Main PID: 136119 (code=exited, status=1/FAILURE)
>          IP: 0B in, 0B out
>         CPU: 10ms
>
> Nov 01 05:28:29 fw systemd[1]: Starting restic-backups-fw.service...
> Nov 01 05:28:29 fw restic[136119]: open /run/restic-backups-fw/includes: no such file or directory
> Nov 01 05:28:29 fw systemd[1]: restic-backups-fw.service: Main process exited, code=exited, status=1/FAILURE
> Nov 01 05:28:29 fw systemd[1]: restic-backups-fw.service: Failed with result 'exit-code'.
> Nov 01 05:28:29 fw systemd[1]: Failed to start restic-backups-fw.service.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/264696#issuecomment-1789021822>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AALHHI7XUBSTBIPT3HQ3EGTYCJJWZAVCNFSM6AAAAAA6YQAL52VHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMYTOOBZGAZDCOBSGI>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
