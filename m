From: "hufman" <hufman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mopidy-ytmusic doesn't find the correct pypi:ytmusicapi version
Date: Tue, 05 Dec 2023 16:59:21 +0000
Message-ID: <272303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272303
X-GitHub-Login: hufman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After upgrading Nixos and Home Manager from 23.05 to 23.11, it seems the ytmusicapi dependency got bumped up too far, and mopidy-ytmusic doesn't want to activate.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install mopidy as a user service with mopidy-ytmusic enabled
2. Watch `journalctl --user -u mopidy` for ytmusic plugin log

It can also be tested with nix-shell:
1. `nix-shell -p mopidy mopidy-ytmusic --run mopidy`
2. Watch the output for ytmusic information

### Expected behavior
YTMusic previously activated and was available in the Iris interface

### Screenshots
Log output:
```
Dec 05 08:24:00 nixos mopidy[234885]: INFO     2023-12-05 08:24:00,669 [234885:MainThread] mopidy.ext
Dec 05 08:24:00 nixos mopidy[234885]:   Disabled extension ytmusic: ytmusicapi<0.30.0,>=0.22.0 required, but found ytmusicapi 1.3.2 at /nix/store/bzfn61pcrik2yxwbs6g01rs4wsa89hxm-mopidy-with-extensions-3.4.1/lib/python3.11/site-packages
Dec 05 08:24:00 nixos mopidy[234885]: INFO     2023-12-05 08:24:00,669 [234885:MainThread] mopidy.__main__
Dec 05 08:24:00 nixos mopidy[234885]:   Enabled extensions: m3u, mpris, file, spotify, mpd, softwaremixer, local, bandcamp, stream, soundcloud, iris, http
Dec 05 08:24:00 nixos mopidy[234885]: INFO     2023-12-05 08:24:00,669 [234885:MainThread] mopidy.__main__
Dec 05 08:24:00 nixos mopidy[234885]:   Disabled extensions: ytmusic
```
Site-packages listing, which shows a ytmusicapi-1.3.2 linked to a package named ytmusicapi-0.25.1, which seems suspicious:
```
$ ls -l /nix/store/bzfn61pcrik2yxwbs6g01rs4wsa89hxm-mopidy-with-extensions-3.4.1/lib/python3.11/site-packages/
...
lrwxrwxrwx 1 root root  112 Dec 31  1969 ytmusicapi -> /nix/store/6xna5wzk6abaj14xipyxwd6f13mn8i6b-python3.11-ytmusicapi-0.25.1/lib/python3.11/site-packages/ytmusicapi
lrwxrwxrwx 1 root root  128 Dec 31  1969 ytmusicapi-1.3.2.dist-info -> /nix/store/6xna5wzk6abaj14xipyxwd6f13mn8i6b-python3.11-ytmusicapi-0.25.1/lib/python3.11/site-packages/ytmusicapi-1.3.2.dist-info
```
### Notify maintainers
@NickHu is the maintainer but @desttinghim might know too, having added the python version pin in #181027

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
hufman@nixos:~$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 5.10.66, NixOS, 23.11 (Tapir), 23.11.20231129.50aa30a`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(hufman): `"home-manager-23.05.tar.gz"`
 - channels(root): `"nixos-23.11, nixos-23.05-23.05, nixos-23.11-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272303
