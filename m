From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add no-broken-symlinks hook
Date: Thu, 23 Jan 2025 18:43:48 +0000
Message-ID: <370750.c2610698791@nixpkgs.nixlore.dev>
In-Reply-To: <370750@nixpkgs.nixlore.dev>
References: <370750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370750#issuecomment-2610698791
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] Bisect says aa1405b6e792e6cb110c46a732ae53e445fc0eaf `stdenv: add no-broken-symlinks hook` broke `systemdMinimal` on `x86_64-linux` `staging`:

```
$ nix build --no-link -f. -L systemdMinimal
...
systemd-minimal> auto-patchelf: 0 dependencies could not be satisfied
systemd-minimal> ERROR: noBrokenSymlinks: the symlink /nix/store/ap7bdzzd6lmjs2ll5p5ahs5i61h0mws5-systemd-minimal-257.2/lib/environment.d/99-environment.conf points to a missing target /etc/environment
systemd-minimal> ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
```
