From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cupsd: Fix ShellCheck issues
Date: Thu, 21 Nov 2024 07:04:55 +0000
Message-ID: <357447.c2490227430@nixpkgs.nixlore.dev>
In-Reply-To: <357447@nixpkgs.nixlore.dev>
References: <357447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357447#issuecomment-2490227430
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Since this is built in a separate environment where (if I understand correctly) only the Nix builders have access, I don't think this is relevant for security.
> 
> No, this is code in preStart, which is run when the service starts (runtime, not build time). How well the service is isolated from the host (if at all) is up to the systemd hardening options for the service, not the Nix build sandbox.

You're right, my bad!
 
> About the updated patch, I think I'd write it as I initially suggested, with parenthesis to create subprocesses: `(umask ... && mkdir -p ...)`. I find it easier to reason about when the umask setting only applies to a single line instead of it causing a state change that lasts for all of the remaining script. And I think it maps from `mkdir -m ... -p ...` quite nicely.

Agreed. I ignored the parentheses originally, but they make a lot of sense for side-effect-ful `umask`.
