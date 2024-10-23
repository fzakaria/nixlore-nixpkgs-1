From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openssh, openssh_hpn, openssh_gssapi: 9.8p1 -> 9.9p1
Date: Wed, 23 Oct 2024 13:55:43 +0000
Message-ID: <350699.c2432290663@nixpkgs.nixlore.dev>
In-Reply-To: <350699@nixpkgs.nixlore.dev>
References: <350699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350699#issuecomment-2432290663
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Review per https://github.com/NixOS/nixpkgs/blob/602fa25bef368e7949f74f7ac6ca3964d4ff1920/pkgs/README.md#package-updates

##### Reviewed points

Tested after rebasing onto [current nixos-unstable](https://github.com/NixOS/nixpkgs/blob/602fa25bef368e7949f74f7ac6ca3964d4ff1920):

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on **x86-64**
- [x] executables tested on **x86-64** (client and server)
- [ ] all depending packages build
- [ ] ~~patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed~~
- [ ] ~~patches that are remotely available are fetched rather than vendored~~

More:

- [x] `nixosTests.openssh` builds/passes
- [x] `nixosTests.ssh-agent` builds/passes
- [x] works on some of my machines

##### Possible improvements

Should we add a hint in the release notes about the removal of DSA signature algorithm?  Suggested wording:

> OpenSSH 9.9 removes support for DSA signatures.  If you still rely on those, you can use a customized package by adding the `--enable-dsa-keys` configure flag, but be warned that DSA signature support is scheduled for ultimate removal in 2025.

Just a suggestion, not really needed, in my opinion.

##### Comments

Thank you for preparing this, @LeSuisse & @wahjava !  Let's merge it in time for the next stable release!
