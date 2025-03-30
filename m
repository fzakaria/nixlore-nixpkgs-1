From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkit: fix building with useSystemd = false
Date: Sun, 30 Mar 2025 07:51:25 +0000
Message-ID: <393045.c2764435763@nixpkgs.nixlore.dev>
In-Reply-To: <393045@nixpkgs.nixlore.dev>
References: <393045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393045#issuecomment-2764435763
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 12f68bf1179ff2b80e8bd08eb93ce503e25a5e3a  `polkit: fix building with useSystemd = false` broke `polkit` build on `x86_64-linux` as:

```
$ nix build --no-link -f. polkit -L
...
polkit> Running custom install script '/nix/store/ygsy9bxnz02122csd8bydvjnmmxc09d8-python3-3.12.9/bin/python3.12 /build/source/meson_post_install.py /nix/store/p2lf4xiyrjiifm492b7pzd6hpjzkbxs8-polkit-126-bin/bin lib/polkit-1 /etc/polkit-1 polkituser'
polkit> Owner and mode of /build/source/build/dest/nix/store/p2lf4xiyrjiifm492b7pzd6hpjzkbxs8-polkit-126-bin/bin/pkexec need to be setuid root (04755) after installation
polkit> Owner of /build/source/build/dest/etc/polkit-1/rules.d needs to be set to root and group to polkituser after installation
polkit> Owner and mode of /build/source/build/dest/nix/store/m2wdi9mfxl8icia674gh49qbma53qz34-polkit-126/lib/polkit-1/polkit-agent-helper-1 need to be setuid root (04755) after installation
polkit> mv: cannot stat 'dest/usr/lib/sysusers.d': No such file or directory
polkit> mv: cannot stat 'dest/usr/lib/tmpfiles.d': No such file or directory
error: builder for '/nix/store/nb6655bps51fqxq2rgd9cic3hsvc15mz-polkit-126.drv' failed with exit code 1;
```
