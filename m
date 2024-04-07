From: "firecat53" <firecat53@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: davfs2.conf created with `=` between keys and values which causes mount failure
Date: Sun, 07 Apr 2024 02:21:33 +0000
Message-ID: <302243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302243
X-GitHub-Login: firecat53
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The most recent [PR that was merged](https://github.com/NixOS/nixpkgs/pull/297014) for davfs2 adds an `=` (equal sign) between keys/values in /etc/davfs2/davfs2.conf. 

/etc/davfs2/davfs2.conf
```
dav_group = davfs2
dav_user = davfs2
```
should be
```
dav_group davfs2
dav_user davfs2
```
According to the man page:
```
The configuration file consists of lines where each line contains a keyword value pair. Keyword and value  are  separated  by spaces and/or tabs.
```

This causes the following error  `journalctl -u mnt-nextcloud.mount`:
```
Apr 06 19:04:17 laptop mount.davfs[561355]: davfs2 1.7.0
Apr 06 19:04:17 laptop mount[561355]: /run/wrappers/bin/mount.davfs:/etc/davfs2/davfs2.conf:1: unknown option
Apr 06 19:04:17 laptop systemd[1]: mnt-nextcloud.mount: Mount process exited, code=exited, status=1/FAILURE
Apr 06 19:04:17 laptop systemd[1]: mnt-nextcloud.mount: Failed with result 'exit-code'.
Apr 06 19:04:17 laptop systemd[1]: Failed to mount Nextcloud webdav mount.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `services.davfs2.enable = true` in configuration.nix
2. Setup systemd mount:
```
systemd.mounts = [
   {
      description = "Nextcloud webdav mount";
      after = ["network-online.target"];
      wants = ["network-online.target"];
      what = "https://nextcloud.domain/remote.php/webdav";
      where = "/mnt/nextcloud";
      options = "uid=1000,gid=100";
      type = "davfs";
    }
  ];
```
4. Set `/etc/davfs2/secrets file using sops-nix or creating the file.
5. `systemctl start mnt-nextcloud.mount`


### Expected behavior
Except to see the webdav mount successfully mounted at /mnt/nextcloud without any log errors.

### Screenshots
N/A

### Additional context
Just looks like an inadvertent change in the latest PR.

### Notify maintainers

@onny
@fgaz 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.01 MiB download, 0.05 MiB unpacked):
  /nix/store/v5lsd029lz5lfhamivbgqyp3zdv94ah2-stdenv-linux
copying path '/nix/store/v5lsd029lz5lfhamivbgqyp3zdv94ah2-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.22, NixOS, 24.05 (Uakari), 24.05.20240403.fd281bd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/n2g5cqwv8qf5p6vjxny6pg3blbdij12k-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/302243
