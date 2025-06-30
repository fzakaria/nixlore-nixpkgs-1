From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-initrd: Fix fsck.xfs failing due to missing sh
Date: Mon, 30 Jun 2025 12:56:10 +0000
Message-ID: <420745.c3019050909@nixpkgs.nixlore.dev>
In-Reply-To: <420745@nixpkgs.nixlore.dev>
References: <420745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420745#issuecomment-3019050909
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I'm still not sure I get it - `nixos/modules/tasks/filesystems/xfs.nix` is supposed to set the shebang to `$out/bin/sh`.~~ 

~~Did this regress? Or is there any other transitive scripts being executed that want the symlink?~~

~~Also cc @ElvishJerricco~~

Edit: I'm stupid. It's explicitly conditionalized on non-systemd-in-initrd.
