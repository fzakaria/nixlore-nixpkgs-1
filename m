From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/binfmt: fix race condition between systemd-tmpfiles and systemd-binfmt
Date: Tue, 12 Mar 2024 17:27:33 +0000
Message-ID: <295370.c1992187331@nixpkgs.nixlore.dev>
In-Reply-To: <295370@nixpkgs.nixlore.dev>
References: <295370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295370#issuecomment-1992187331
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a related question though.

Shouldn't we make sure that `systemd-tmpfiles-resetup.service` is pulled in by all systemd units that depend on `systemd-tmpfiles-setup.service` too?


Those being:

```
./units/systemd-journal-catalog-update.service:After=local-fs.target systemd-tmpfiles-setup.service
./units/systemd-journal-flush.service:Before=systemd-tmpfiles-setup.service
./units/systemd-firstboot.service:After=systemd-sysusers.service systemd-tmpfiles-setup.service
./units/systemd-sysext.service:Before=sysinit.target systemd-tmpfiles-setup.service
./units/systemd-confext.service:Before=sysinit.target systemd-tmpfiles-setup.service
```
