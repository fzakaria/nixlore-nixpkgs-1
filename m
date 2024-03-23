From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mailutils looks for its config file at ${pkgs.mailutils}/etc/mailutils.conf instead of /etc/mailutils.conf
Date: Sat, 23 Mar 2024 07:03:30 +0000
Message-ID: <297477.c2016383996@nixpkgs.nixlore.dev>
In-Reply-To: <297477@nixpkgs.nixlore.dev>
References: <297477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297477#issuecomment-2016383996
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should have been fixed in `nixos-unstable` by:
https://github.com/NixOS/nixpkgs/pull/273697
but was not backported.

```bash
#--nixos-23.11
nix shell nixpkgs#mailutils
mailutils info sysconfdir
SYSCONFDIR=/nix/store/gp83rlmmzml3ywlg0hn9zn5z233wwwjc-mailutils-3.16/etc

#--nixos-unstable
nix shell nixpkgs-unstable#mailutils
mailutils info sysconfdir
SYSCONFDIR=/etc
```
