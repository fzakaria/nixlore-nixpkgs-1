From: "leonardohn" <leonardohn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-stage-1: Use common bin for /sbin
Date: Sun, 18 Aug 2024 09:40:35 +0000
Message-ID: <327506.c2295196735@nixpkgs.nixlore.dev>
In-Reply-To: <327506@nixpkgs.nixlore.dev>
References: <327506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327506#issuecomment-2295196735
X-GitHub-Login: leonardohn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if caused by this PR, but there's something weird with systemd initrd: on unstable-small from today, my mdadm array stopped being assembled at boot, dropping me on the recovery shell. `mdadm` command is available, and a `mdadm -As` is enough to bring the array up, but then it's hard to continue booting. Does not happen on 20240804. Disabling `boot.initrd.systemd.enable` allows me to boot fine on current unstable-small. Could this be caused by this PR?

I can confirm the problem with mdadm only happens after this specific commit. Pinning the nixpkgs input to the commit just before this one (github:NixOS/nixpkgs/0af9d835c27984b3265145f8e3cbc6c153479196) temporarily fixes the issue.
