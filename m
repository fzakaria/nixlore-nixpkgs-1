From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sudo-rs: add meta.mainProgram
Date: Wed, 23 Apr 2025 16:44:59 +0000
Message-ID: <401168.c2824915824@nixpkgs.nixlore.dev>
In-Reply-To: <401168@nixpkgs.nixlore.dev>
References: <401168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401168#issuecomment-2824915824
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which problem does this solve? Running the binary directly is never going to work AFAIK, since it needs to be setuid, and we cannot have setuid binaries in the nix store. The sudo-rs module adds a security wrapper to the path that has the setuid bit and that calls `${cfg.package.out}/bin/sudo`.
> 
> So, I'm not necessarily against this change, since the main program is indeed `sudo`, but I'm skeptical that this is ever going to be really useful.

Mainly to use `lib.getExe` instead of `lib.getExe' "sudo"`, for consistency reasons. Also, as sudo has a `meta.mainProgram`, I think it's valuable to have the same behavior.
