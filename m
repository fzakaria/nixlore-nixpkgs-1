From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: fix bcachefs filesystem with symlinks
Date: Mon, 18 Dec 2023 15:25:37 +0000
Message-ID: <268127.c1860807138@nixpkgs.nixlore.dev>
In-Reply-To: <268127@nixpkgs.nixlore.dev>
References: <268127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268127#issuecomment-1860807138
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kloenk I'm not sure I follow. My concern is that we have to `readlink -f` the device for scripted initrd before we `bcachefs unlock` it, but we don't have to do that for systemd initrd. There is a line of code that literally runs `bcachefs unlock` on the device without `readlink -f`'ing it.

https://github.com/NixOS/nixpkgs/blob/6d461357c1350109aa5ce93ec31ef3e27f953980/nixos/modules/tasks/filesystems/bcachefs.nix#L89

My question is *why is there this discrepancy between when we need to `readlink -f` the device?* It has nothing to do with checking that the device exists.
