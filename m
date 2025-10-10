From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: Make all OVMF images from QEMU package available
Date: Fri, 10 Oct 2025 20:00:23 +0000
Message-ID: <421549.c3392150208@nixpkgs.nixlore.dev>
In-Reply-To: <421549@nixpkgs.nixlore.dev>
References: <421549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421549#issuecomment-3392150208
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that this causes an error when `systemd.enableStrictShellChecks = true`, see #449989. You probably either want to fix that or disable the lint note

According to [SC2046](https://www.shellcheck.net/wiki/SC2046), this is one case where the reported behavior is the desired one, so the way to go is to disable the lint note, by placing this comment:

`# shellcheck disable=SC2046`

immediately above the line with the `cp -sfv $(...`
