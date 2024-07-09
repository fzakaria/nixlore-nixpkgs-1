From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild --target-host fails over ssh with --use-remote-sudo and `RequestTTY=force` in NIX_SSHOPTS
Date: Tue, 09 Jul 2024 22:30:25 +0000
Message-ID: <282856.c2218840034@nixpkgs.nixlore.dev>
In-Reply-To: <282856@nixpkgs.nixlore.dev>
References: <282856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282856#issuecomment-2218840034
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I briefly had `nixos-rebuild switch --target-host` working, but now it just hangs indefinitely. No luck with `NIX_SSHOPTS="-o RequestTTY=force"` and/or [`NIXOS_SWITCH_USE_DIRTY_ENV=1`](https://discourse.nixos.org/t/which-commands-are-required-for-remote-switch/17936/8?u=n8henrie).

EDIT: Apparently my issue may have been that the target was running out of space; no error message was presented, so it took a while to figure this out, but after freeing up some space I was able to complete the remote build.
