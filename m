From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] sysbox: init at 0.6.2
Date: Sat, 19 Oct 2024 22:09:21 +0000
Message-ID: <273241.c2424234963@nixpkgs.nixlore.dev>
In-Reply-To: <273241@nixpkgs.nixlore.dev>
References: <273241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273241#issuecomment-2424234963
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm how feasible would it be to swap to a source build?

Looking at the `sysbox` repo, it's really just using Git submodules to reference the individual component repos (`sysbox-ipc`, `sysbox-runc`, `sysbox-mgr`, `sysbox-fs`) and running their `make` builds which are really just Go module builds (which we can use the `buildGoModule` derivation wrapper for).

https://github.com/nestybox/sysbox/blob/ad23dca8b4c4a485eb74f63eb9dc704767f79003/Makefile#L221-L271

That would mean we have 1 Nix package for each Sysbox module and the Sysbox NixOS module would bundle all of them into its own systemd unit.

I'm not sure if the pre-compiled binaries for Debian from the GitHub release need a bunch of ELF patching (though the default fixup phase should already do this).
