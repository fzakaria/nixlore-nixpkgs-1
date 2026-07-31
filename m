From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch` with root only access to the daemon system breaks due to the non properly working `--use-remote-sudo` flag
Date: Fri, 31 Jul 2026 08:27:27 +0000
Message-ID: <417006.c5140898745@nixpkgs.nixlore.dev>
In-Reply-To: <417006@nixpkgs.nixlore.dev>
References: <417006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417006#issuecomment-5140898745
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey [@thiagokokada](https://github.com/thiagokokada) (pinging the maintainer of of `nixos-rebuild-ng`), I was going open an issue about this, though it's seemly the same root cause of this one.
> 
> This issue makes using `--ask-sudo-password` is effectively useless with `--target-host`, since it seemingly requires the remote user to already be in `nix.settings.trusted-users` which is a passwordless method of obtaining root anyway. Ideally, the stuff that needs copying to the remote nix store should use the remote `root` user that's accessible via `sudo`

I would appreciate a PR here. I don't have much time to work on `nixos-rebuild-ng` anymore so I am mostly focusing in small fixes and also this is not a case that is an issue for me (I always run my systems with `nix.settings.trusted-users = ["@wheel"]`), so it will be probably a low priority item if I ever ends up getting to it.
