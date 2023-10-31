From: "ca5ua1" <ca5ua1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: appimage-run unable to find library
Date: Tue, 31 Oct 2023 03:31:25 +0000
Message-ID: <264509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264509
X-GitHub-Login: ca5ua1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm unable to run [lrcget](https://github.com/tranxuanthang/lrcget/releases/tag/0.2.1) with NixOS intended way, with `appimage-run`
I was able to run it with `$LD_LIBRARY_PATH` but loading not `libthai` as I guess it should but from steam-run's libs.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Download appimage
2. Try to run it with appimage-run
3. set `LD_LIBRARY_PATH` to steam-run's libs (I've found one with `fd libthai /nix/store `)

### Expected behavior
Able to `appimage-run ./lrcget_0.2.1_amd64.AppImage`

### Screenshots
```
Downloads ➤ appimage-run ./lrcget_0.2.1_amd64.AppImage
lrcget_0.2.1_amd64.AppImage installed in /home/casual/.cache/appimage-run/81d13ad0c4c1c358a939bad4ab318fab443461ccd02f9e1061329c8d8a58ceb9
lrcget: error while loading shared libraries: libthai.so.0: cannot open shared object file: No such file or directory

Downloads ➤ nix-shell -p libthai
this path will be fetched (0.01 MiB download, 0.05 MiB unpacked):
  /nix/store/wc0w5s93apa8izklkh2dmmzg497x96ds-libthai-0.1.29-dev
copying path '/nix/store/wc0w5s93apa8izklkh2dmmzg497x96ds-libthai-0.1.29-dev' from 'https://cache.nixos.org'...

[nix-shell:~/Downloads]$ appimage-run ./lrcget_0.2.1_amd64.AppImage
lrcget_0.2.1_amd64.AppImage installed in /home/casual/.cache/appimage-run/81d13ad0c4c1c358a939bad4ab318fab443461ccd02f9e1061329c8d8a58ceb9
lrcget: error while loading shared libraries: libthai.so.0: cannot open shared object file: No such file or directory

[nix-shell:~/Downloads]$ LD_LIBRARY_PATH=$LD_LIBRARY_PATH:/nix/store/7irqfyfwpab9gm9z5hgvg9xjn2ph0mh1-libthai-0.1.29/lib appimage-run ./lrcget_0.2.1_amd64.AppImage           
lrcget_0.2.1_amd64.AppImage installed in /home/casual/.cache/appimage-run/81d13ad0c4c1c358a939bad4ab318fab443461ccd02f9e1061329c8d8a58ceb9
lrcget: error while loading shared libraries: libthai.so.0: wrong ELF class: ELFCLASS32

[nix-shell:~/Downloads]$ LD_LIBRARY_PATH=$LD_LIBRARY_PATH:/nix/store/7qmljwan3x9k6mdfyx79h5z27fjy7cg1-steam-run-usr-target/lib/ appimage-run ./lrcget_0.2.1_amd64.AppImage
lrcget_0.2.1_amd64.AppImage installed in /home/casual/.cache/appimage-run/81d13ad0c4c1c358a939bad4ab318fab443461ccd02f9e1061329c8d8a58ceb9
Could not determine the accessibility bus address
Database file path: /home/casual/.local/share/net.lrclib.lrcget/db.sqlite3
*App runs normally*
...
```

### Additional context
I guess it may be related to errors in lrcget itself but before making issue at their repo I want to consult with you as there is no similar issues at their repo.



### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.8-zen1, NixOS, 23.11 (Tapir), 23.11.20231026.63678e9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"nixos-23.05, nixpkgs"`
 - channels(casual): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264509
