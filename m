From: "bct" <bct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgmatic: do not use pg_dumpall when a format is set
Date: Tue, 03 Jun 2025 19:19:13 +0000
Message-ID: <413251.c2936828890@nixpkgs.nixlore.dev>
In-Reply-To: <413251@nixpkgs.nixlore.dev>
References: <413251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413251#issuecomment-2936828890
X-GitHub-Login: bct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right, the `PATH` approach won't work - I didn't think it all the way through. `borgmatic` does not use sudo itself.

I've been handling this with postgres configuration that allows root to log in as `postgres` with peer auth:

https://github.com/bct/nix-config/blob/da509b8fac2f5743fde38d167fda15d744a6c679/nixos/lan/yuggoth/guests/db/postgres.nix#L41-L56

But what we're doing with `sudo` does seem like a fairly tidy way to do it automatically.
