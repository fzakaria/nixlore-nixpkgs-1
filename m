From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.05] oath-toolkit: 2.6.11 -> 2.6.12, migrate to by-name
Date: Tue, 08 Oct 2024 10:16:48 +0000
Message-ID: <347151.c2399445065@nixpkgs.nixlore.dev>
In-Reply-To: <347151@nixpkgs.nixlore.dev>
References: <347151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347151#issuecomment-2399445065
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Review per https://github.com/NixOS/nixpkgs/tree/f6f24b0bbb0461887719d10c77c9fe81e7bea37d/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86-64
- [x] executables tested on x86-64
- [x] all depending packages build (see below)

Not applicable:

- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [ ] patches that are remotely available are fetched rather than vendored

More:

- [x] `nixosTests.pam-oath-login` builds/succeeds
- [x] `oathtool` command-line tool generates correct codes

Everything has been tested after cherry-picking both commits onto [current nixos-24.05](https://github.com/NixOS/nixpkgs/tree/bc947f541ae55e999ffdb4013441347d83b00feb).

##### Result of `nixpkgs-review --branch release-24.05` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  22 packages built:

- ceph
- ceph-client
- ceph-csi
- ceph.dev
- ceph.doc
- libceph (ceph.lib ,libceph.dev ,libceph.doc ,libceph.lib ,libceph.man)
- ceph.man
- krunner-pass
- oath-toolkit
- passExtensions.pass-otp
- plasma-pass
- qemu_full
- qemu_full.debug
- qemu_full.ga
- quickemu
- quickgui
- rofi-pass
- rofi-pass-wayland
- samba4Full
- samba4Full.dev
- samba4Full.man
- sogo

##### Comments

Notifying maintainer @schnusch .

As with [my pull request for master](https://github.com/NixOS/nixpkgs/pull/346617), I'm not using the pam module of the package and hence can't judge its functionality.  But `nixosTests.pam-oath-login` builds/succeeds (see above), so I guess the pam module is still working.
