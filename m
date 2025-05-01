From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: cancelling a rebuild with --target-host and --build-host
Date: Thu, 01 May 2025 11:06:09 +0000
Message-ID: <403269.c2844652945@nixpkgs.nixlore.dev>
In-Reply-To: <403269@nixpkgs.nixlore.dev>
References: <403269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403269#issuecomment-2844652945
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Related to nixos-rebuild-ng not allocating a pseudo TTY any more?

I think this may actually be related to the usage of `ControlPath`, maybe as an experiment we can remove `ControlPath` support and see if the process gets killed?

I don't want to allocate a pseudo-TTY though since this opens a whole other can of worms with issues. I would prefer to keep the current behavior even if it is unfixable than to return usage of pseudo-TTY. Folks that want to opt-in to pseudo-TTY can still set `NIX_SSHOPTS=-tt` (this will trigger a warning, but I can remove the warning if this is something folks wants to use).
