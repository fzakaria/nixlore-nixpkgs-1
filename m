From: "j0hax" <j0hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/locate: nobody group not working for database updates
Date: Mon, 20 Jan 2025 16:40:11 +0000
Message-ID: <375343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375343
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

`update-locatedb.service` fails with
> bad group ID `65534' for user `nobody': Operation not permitted

### Steps to reproduce

Set `services.locate.enable = true;` in the NixOS Configuration.

(Note: I haven't touched the other module options)

### Expected behaviour

The locate database is successfully updated periodically.

### Screenshots

_No response_

### Relevant log output

```console
Aug 20 06:05:25 kirby systemd[1]: Started Update Locate Database.
Aug 20 06:05:25 kirby su[915]: Successful su for nobody by root
Aug 20 06:05:25 kirby su[915]: pam_unix(su:session): session opened for user nobody(uid=65534) by (uid=0)
Aug 20 06:05:25 kirby su[915]: pam_unix(su:session): session closed for user nobody
Aug 20 06:05:25 kirby su[978]: Successful su for nobody by root
Aug 20 06:05:25 kirby su[978]: pam_unix(su:session): session opened for user nobody(uid=65534) by (uid=0)
Aug 20 06:05:25 kirby su[978]: pam_unix(su:session): session closed for user nobody
Aug 20 06:05:25 kirby su[981]: Successful su for nobody by root
Aug 20 06:05:25 kirby su[981]: pam_unix(su:session): session opened for user nobody(uid=65534) by (uid=0)
Aug 20 06:05:26 kirby update-locatedb-start[983]: /nix/store/ajymwgc23snyw48wvkapw4qjggsi2vbw-findutils-4.10.0/bin/find: '/var/db/sudo': Permission denied
Aug 20 06:05:26 kirby update-locatedb-start[983]: /nix/store/ajymwgc23snyw48wvkapw4qjggsi2vbw-findutils-4.10.0/bin/find: '/var/log/private': Permission denied
Aug 20 06:05:26 kirby update-locatedb-start[983]: /nix/store/ajymwgc23snyw48wvkapw4qjggsi2vbw-findutils-4.10.0/bin/find: '/var/lib/portables': Permission denied
Aug 20 06:05:26 kirby update-locatedb-start[983]: /nix/store/ajymwgc23snyw48wvkapw4qjggsi2vbw-findutils-4.10.0/bin/find: '/var/lib/machines': Permission denied
Aug 20 06:05:26 kirby update-locatedb-start[983]: /nix/store/ajymwgc23snyw48wvkapw4qjggsi2vbw-findutils-4.10.0/bin/find: '/var/lib/private': Permission denied
Aug 20 06:05:26 kirby update-locatedb-start[983]: /nix/store/ajymwgc23snyw48wvkapw4qjggsi2vbw-findutils-4.10.0/bin/find: '/var/lib/NetworkManager-fortisslvpn': Permissi>
Aug 20 06:05:26 kirby update-locatedb-start[983]: /nix/store/ajymwgc23snyw48wvkapw4qjggsi2vbw-findutils-4.10.0/bin/find: '/var/lib/geoclue/.cache': Permission denied
Aug 20 06:05:26 kirby update-locatedb-start[983]: /nix/store/ajymwgc23snyw48wvkapw4qjggsi2vbw-findutils-4.10.0/bin/find: '/root': Permission denied
Aug 20 06:05:26 kirby update-locatedb-start[983]: /nix/store/ajymwgc23snyw48wvkapw4qjggsi2vbw-findutils-4.10.0/bin/find: '/etc/ipsec.d': Permission denied
Aug 20 06:05:26 kirby update-locatedb-start[983]: /nix/store/ajymwgc23snyw48wvkapw4qjggsi2vbw-findutils-4.10.0/bin/find: '/etc/NetworkManager/system-connections': Permi>
Aug 20 06:05:26 kirby update-locatedb-start[983]: /nix/store/ajymwgc23snyw48wvkapw4qjggsi2vbw-findutils-4.10.0/bin/find: '/home/johannes': Permission denied
Aug 20 06:05:26 kirby update-locatedb-start[983]: /nix/store/ajymwgc23snyw48wvkapw4qjggsi2vbw-findutils-4.10.0/bin/find: '/lost+found': Permission denied
Aug 20 06:05:26 kirby su[981]: pam_unix(su:session): session closed for user nobody
Aug 20 06:05:26 kirby systemd[1]: update-locatedb.service: Deactivated successfully.
...
Jan 20 08:26:06 kirby systemd[1]: Started Update Locate Database.
Jan 20 08:26:07 kirby su[1228]: Successful su for nobody by root
Jan 20 08:26:07 kirby su[1228]: bad group ID `65534' for user `nobody': Operation not permitted
Jan 20 08:26:07 kirby update-locatedb-start[1228]: setgid: Operation not permitted
Jan 20 08:26:07 kirby su[1234]: Successful su for nobody by root
Jan 20 08:26:07 kirby su[1234]: bad group ID `65534' for user `nobody': Operation not permitted
Jan 20 08:26:07 kirby update-locatedb-start[1234]: setgid: Operation not permitted
Jan 20 08:26:07 kirby su[1236]: Successful su for nobody by root
Jan 20 08:26:07 kirby update-locatedb-start[1236]: setgid: Operation not permitted
Jan 20 08:26:07 kirby su[1236]: bad group ID `65534' for user `nobody': Operation not permitted
Jan 20 08:26:08 kirby systemd[1]: update-locatedb.service: Deactivated successfully.
Jan 20 08:26:08 kirby systemd[1]: update-locatedb.service: Consumed 1.111s CPU time, 3.9M memory peak, 20.7M read from disk.
```

### Additional context

Looking at old logs, the updates appeared to work as expected on my system in August. I'm not quite sure what went wrong.

The `nobody` user appears to exist as well as `nogroup`:
```console
$ id nobody
uid=65534(nobody) gid=65534(nogroup) groups=65534(nogroup)
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.9, NixOS, 25.05 (Warbler), 25.05.20250119.aa6ae0a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/qj56cprlnvx9fqqsajb07yw6zc359jba-source`


### Notify maintainers

@SuperSandro2000 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/375343
