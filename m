From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cupsd: Fix ShellCheck issues
Date: Wed, 20 Nov 2024 21:20:00 +0000
Message-ID: <357447.c2489563314@nixpkgs.nixlore.dev>
In-Reply-To: <357447@nixpkgs.nixlore.dev>
References: <357447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357447#issuecomment-2489563314
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is equivalent to the original code.
> 
> Not exactly. The original code made the directory and set the permissions atomically, whereas the new code has a small time window where the directory is made but without the proper permissions. This might introduce a security issue.

I meant *semantically* equivalent (to make sure it doesn't break anything), sorry. Since this is built in a separate environment where (if I understand correctly) only the Nix builders have access, I don't think this is relevant for security.

> Does shellcheck also complain about `install` used in similar way? Or how about using `(umask ... && mkdir -p ...)`?

I've added a commit to use `umask` + `mkdir -p`, which changes the semantics, by giving parent directories different permissions.
