From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add no-broken-symlinks hook
Date: Thu, 23 Jan 2025 19:41:03 +0000
Message-ID: <370750.c2610866000@nixpkgs.nixlore.dev>
In-Reply-To: <370750@nixpkgs.nixlore.dev>
References: <370750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370750#issuecomment-2610866000
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `bluez` is also broken on` x86_64-linux` `staging` as:

```
$ nix build --no-link -f. -L bluez
...
bluez> stripping (with command strip and flags -S -p) in  /nix/store/pa3rqk9i6mj7jvdjf9afpvaa9hdg1q77-bluez-5.79-test/bin
bluez> ERROR: noBrokenSymlinks: the symlink /nix/store/smnbszll1x0hdj8sg11f9mkyfj0h8r5z-bluez-5.79/etc/bluetooth/main.conf points to a missing target /etc/bluetooth/main.conf
bluez> ERROR: noBrokenSymlinks: the symlink /nix/store/smnbszll1x0hdj8sg11f9mkyfj0h8r5z-bluez-5.79/etc/bluetooth/input.conf points to a missing target /etc/bluetooth/input.conf
bluez> ERROR: noBrokenSymlinks: the symlink /nix/store/smnbszll1x0hdj8sg11f9mkyfj0h8r5z-bluez-5.79/etc/bluetooth/network.conf points to a missing target /etc/bluetooth/network.conf
bluez> ERROR: noBrokenSymlinks: found 3 dangling symlinks and 0 reflexive symlinks
```
