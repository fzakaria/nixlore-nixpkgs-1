From: "kpcyrd" <kpcyrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebuilderd: init at 0.22.1
Date: Fri, 20 Sep 2024 22:00:52 +0000
Message-ID: <343334.c2364674021@nixpkgs.nixlore.dev>
In-Reply-To: <343334@nixpkgs.nixlore.dev>
References: <343334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343334#issuecomment-2364674021
X-GitHub-Login: kpcyrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi! :) There's a few things missing, I don't know much about nix but you could use this as a reference:

https://gitlab.archlinux.org/archlinux/packaging/packages/rebuilderd/-/blob/d97a4ee5cca43f9c26717d1b4fd3cadbfaef5b51/PKGBUILD#L44-106

The built packages on Arch Linux look like this:

**rebuilderd**
```
/etc/
/etc/rebuilderd-sync.conf
/etc/rebuilderd-worker.conf
/etc/rebuilderd.conf
/usr/
/usr/bin/
/usr/bin/rebuilderd
/usr/bin/rebuilderd-worker
/usr/lib/
/usr/lib/systemd/
/usr/lib/systemd/system/
/usr/lib/systemd/system/rebuilderd-sync@.service
/usr/lib/systemd/system/rebuilderd-sync@.timer
/usr/lib/systemd/system/rebuilderd-worker@.service
/usr/lib/systemd/system/rebuilderd.service
/usr/lib/sysusers.d/
/usr/lib/sysusers.d/rebuilderd.conf
/usr/lib/tmpfiles.d/
/usr/lib/tmpfiles.d/rebuilderd.conf
/usr/libexec/
/usr/libexec/rebuilderd/
/usr/libexec/rebuilderd/rebuilder-archlinux.sh
/usr/libexec/rebuilderd/rebuilder-debian.sh
/usr/libexec/rebuilderd/rebuilder-tails.sh
/usr/share/
/usr/share/man/
/usr/share/man/man1/
/usr/share/man/man1/rebuilderd-worker.1.gz
/usr/share/man/man1/rebuilderd.1.gz
/usr/share/man/man5/
/usr/share/man/man5/rebuilderd-sync.conf.5.gz
/usr/share/man/man5/rebuilderd-worker.conf.5.gz
/usr/share/man/man5/rebuilderd.conf.5.gz
```
**rebuilderd-tools**
```
/usr/
/usr/bin/
/usr/bin/rebuildctl
/usr/share/
/usr/share/bash-completion/
/usr/share/bash-completion/completions/
/usr/share/bash-completion/completions/rebuildctl
/usr/share/doc/
/usr/share/doc/rebuilderd/
/usr/share/doc/rebuilderd/README.md
/usr/share/fish/
/usr/share/fish/vendor_completions.d/
/usr/share/fish/vendor_completions.d/rebuildctl.fish
/usr/share/man/
/usr/share/man/man1/
/usr/share/man/man1/rebuildctl.1.gz
/usr/share/zsh/
/usr/share/zsh/site-functions/
/usr/share/zsh/site-functions/_rebuildctl
```
The Arch Linux package implements a basic authentication system that works through `gid` group membership and filesystem permissions, that's why `sysusers.d` is used to configure a system group and `tmpfiles.d` to setup directory permissions.

You would also likely want to ship the systemd units, default config files and shell completions. :)

Thank you!
