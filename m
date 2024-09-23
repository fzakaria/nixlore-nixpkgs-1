From: "TonyBostonTB" <TonyBostonTB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: paperless-ngx file permissions seem to be wrong
Date: Mon, 23 Sep 2024 13:36:41 +0000
Message-ID: <343961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343961
X-GitHub-Login: TonyBostonTB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Some files and directories are owned by root and therefore we get a permission denied when processing documents

```
> $ ll /var/lib/paperless                                                                                                                                                                                        
total 330052
-rw------- 1 paperless paperless     40960 23. Sep 15:04 celerybeat-schedule.db
-rw------- 1 paperless paperless 332464914 11. Aug 14:05 classification_model.pickle
drwxrwxrwx 2 root      root           4096 14. Aug 22:53 consume
-rw------- 1 paperless paperless   5431296 23. Sep 15:05 db.sqlite3
drwxr-xr-x 2 root      root           4096 10. Aug 11:58 index
drwx--x--x 2 paperless paperless      4096 21. Sep 23:10 log
drwxr-xr-x 3 paperless paperless      4096 14. Aug 22:53 media
-r-------- 1 paperless paperless        64  8. Aug 13:53 nixos-paperless-secret-key
lrwxrwxrwx 1 paperless paperless        50 14. Aug 22:53 paperless-manage -> /nix/store/a11k3r5fwqq8xy20sm5k2dcxprhr32x3-manage
-rw------- 1 paperless paperless         7 11. Aug 13:48 src-version
```

After chown'ing them to paperless everything works.

I am not sure if I messed this up but then I'd presume that nix would take care on these permissions

### Steps To Reproduce
Steps to reproduce the behavior:
1. install as per documentation https://wiki.nixos.org/wiki/Paperless
2. create superuser
3. import backup (if there is one)
4. list file permissions at /var/lib/paperless
5. scan document and import
6.  get permissions error

### Expected behavior
Documents should be scanned, tagged and imported.

### Notify maintainers
@lukegb @gador @erikarvstedt @leona

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.44, NixOS, 24.05 (Uakari), 24.05.20240810.a781ff3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.1`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/61502m9h1jl40j7sxbcyjdm6qi1k7x97-source`
 ```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343961
