From: "devvythelopper" <devvythelopper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: invalid cross device link on moving file to trash
Date: Sat, 30 Dec 2023 18:10:21 +0000
Message-ID: <277763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277763
X-GitHub-Login: devvythelopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When you try to move a file on a bind mount (on the same filesystem) into the trash, you will get "Unable to trash file across filesystem boundaries" error.

I believe this to be a kernel bug, so I'm not sure this is the right place to report this bug.

### Steps To Reproduce

1. create a bind-mount `mount -o bind /home/[your-user]/some/path /some-path`
2. try to move a file under /some-path/... to trash for example via gnome's `gio trash /some-path/testfile`. 
3. You can add a `strace` in front of `gio ...` to see the kernel stumbling over the filesystem boundary ("EXDEV (Invalid cross-device link)")

### Expected behavior

1. have the file be moved to the trash at `/home/[your-user]/.local/share/Trash`
2. OR having the ability to configure a trash location for this mount point (/some-path/.Trash)


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 23.11 (Tapir), 23.11.git.d02d818f22c7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
find: ‘/nix/var/nix/profiles/per-user/[redacted]’: Permission denied
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11"`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277763
