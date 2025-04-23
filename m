From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sudo-rs: add meta.mainProgram
Date: Wed, 23 Apr 2025 16:35:00 +0000
Message-ID: <401168.c2824890069@nixpkgs.nixlore.dev>
In-Reply-To: <401168@nixpkgs.nixlore.dev>
References: <401168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401168#issuecomment-2824890069
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which problem does this solve? Running the binary directly is never going to work AFAIK, since it needs to be setuid, and we cannot have setuid binaries in the nix store.
The sudo-rs module adds a security wrapper to the path that has the setuid bit and that calls `${cfg.package.out}/bin/sudo`.

So, I'm not necessarily against this change, since the main program is indeed `sudo`, but I'm skeptical that this is ever going to be really useful.
