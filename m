From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socat: 1.8.0.1 -> 1.8.0.2
Date: Fri, 13 Dec 2024 11:26:17 +0000
Message-ID: <364407.c2541236776@nixpkgs.nixlore.dev>
In-Reply-To: <364407@nixpkgs.nixlore.dev>
References: <364407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364407#issuecomment-2541236776
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Review per https://github.com/NixOS/nixpkgs/tree/a73246e2eef4c6ed172979932bc80e1404ba2d56/pkgs#package-updates

##### Reviewed points

Everything tested after cherry-picking the commit onto [recent nixos-unstable](https://github.com/NixOS/nixpkgs/commit/a73246e2eef4c6ed172979932bc80e1404ba2d56):

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on *x86-64*
- [x] executables tested on *x86-64*
- [ ] all depending packages build (*too many*)

not applicable:

- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [ ] patches that are remotely available are fetched rather than vendored

more tests:

- [x] `socat tcp-listen:12345 -` works fine
- [x] `socat pty,link=/dev/modem,ignoreeof /dev/null,ignoreeof` works fine (used by one of my vm tests to simulate a broken serial modem)

##### Comments

Note that this release fixes [CVE-2024-54661](http://www.dest-unreach.org/socat/contrib/socat-secadv9.html).  However, from skimming over that advisory, I get the impression that this CVE only affects the build process.  Nevertheless, I approve and recommend merging this.
