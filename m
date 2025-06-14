From: "indiv0" <indiv0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.transmission: Service fails to launch
Date: Sat, 14 Jun 2025 03:40:39 +0000
Message-ID: <410761.c2972217230@nixpkgs.nixlore.dev>
In-Reply-To: <410761@nixpkgs.nixlore.dev>
References: <410761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410761#issuecomment-2972217230
X-GitHub-Login: indiv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing a similar error with `acme-setup.service` as well:

```
× acme-setup.service - Set up the ACME certificate renewal infrastructure
     Loaded: loaded (/etc/systemd/system/acme-setup.service; linked; preset: ignored)
     Active: failed (Result: exit-code) since Fri 2025-06-13 23:39:32 EDT; 3s ago
 Invocation: 6a2a55b096d84058a6231ce228bd02f7
    Process: 749223 ExecStartPre=/nix/store/jkidkp2zldg7ybrrbcfk207az3kpbbbf-acme-setup-privileged/bin/acme-setup-privileged (code=exited, status=238/STATE_DIRECTORY)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 1.9M
        CPU: 6ms

Jun 13 23:39:32 lab-ca-nas-01 systemd[1]: Starting Set up the ACME certificate renewal infrastructure...
Jun 13 23:39:32 lab-ca-nas-01 (ivileged)[749223]: acme-setup.service: Failed to set up special execution directory in /var/lib: Too many levels of symbolic links
Jun 13 23:39:32 lab-ca-nas-01 (ivileged)[749223]: acme-setup.service: Failed at step STATE_DIRECTORY spawning /nix/store/jkidkp2zldg7ybrrbcfk207az3kpbbbf-acme-setup-privileged/bin/acme-setup-privileged: Too many levels of symbolic links
Jun 13 23:39:32 lab-ca-nas-01 systemd[1]: acme-setup.service: Control process exited, code=exited, status=238/STATE_DIRECTORY
Jun 13 23:39:32 lab-ca-nas-01 systemd[1]: acme-setup.service: Failed with result 'exit-code'.
Jun 13 23:39:32 lab-ca-nas-01 systemd[1]: Failed to start Set up the ACME certificate renewal infrastructure.
```

In my case, `/var/lib/acme` is a symlink pointing to `/persist/var/lib/acme`:

```
  systemd.tmpfiles.rules = [
    "L /var/lib/acme - - - - /persist/var/lib/acme"
  ];
```
