From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/switch-to-configuration: add sysinit-reactivation.target
Date: Wed, 13 Dec 2023 05:24:37 +0000
Message-ID: <271067.c1853289414@nixpkgs.nixlore.dev>
In-Reply-To: <271067@nixpkgs.nixlore.dev>
References: <271067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271067#issuecomment-1853289414
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this PR support the case when systemd-tmpfiles creates files in a filesystem location, which must be mounted first?
It looks like the upstream switch-to-configuration.pl works in the following order:
1. [parses fstab](https://github.com/NixOS/nixpkgs/blob/c4e2e52a2113b59cf58da441f6833fd86c682f71/nixos/modules/system/activation/switch-to-configuration.pl#L659), but does not mount filesystems (leaving this to `local-fs.target`)
2. [runs systemd-tmpfiles command](https://github.com/NixOS/nixpkgs/blob/c4e2e52a2113b59cf58da441f6833fd86c682f71/nixos/modules/system/activation/switch-to-configuration.pl#L894)
3. [restarts](https://github.com/NixOS/nixpkgs/blob/c4e2e52a2113b59cf58da441f6833fd86c682f71/nixos/modules/system/activation/switch-to-configuration.pl#L924C43-L924C43) and starts systemd units, perhaps one of which is `local-fs.target`?

I'm not sure about `local-fs.target`, but it looks like `systemd-tmpfiles` is called before mounting... Probably #262295 is related.
