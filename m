From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild with --target-host hangs in github action environment
Date: Sun, 22 Oct 2023 12:43:12 +0000
Message-ID: <262686.c1774084970@nixpkgs.nixlore.dev>
In-Reply-To: <262686@nixpkgs.nixlore.dev>
References: <262686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262686#issuecomment-1774084970
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ![20231022_20h18m40s_grim](https://github.com/NixOS/nixpkgs/assets/30264485/c7cde134-a2fb-4d99-af8a-81adeeb2007a)
> 
> It seams `systemd-run --pty` will hang if no tty is available. Not sure if it's a feature or bug.

BTW, from the `systemd-run` manual it seems that this is a feature. `--pty` will connect to the terminal it is invoked on, and there is no fallback unless `--pipe` is passed.

So adding both flags seems correct in this case.
