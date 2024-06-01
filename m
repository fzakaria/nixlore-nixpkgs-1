From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Sat, 01 Jun 2024 21:51:51 +0000
Message-ID: <294504.c2143603437@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2143603437
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dbaynard could you give the following a go?
> 
> ```
> caffeinate -i -- time nix build -L 'github:wolfgangwalther/nixpkgs/ld64-postgresql-outputs#postgresql' --keep-going
> caffeinate -i -- time nix build -L 'github:wolfgangwalther/nixpkgs/ld64-postgresql-outputs#postgresql_jit' --keep-going
> caffeinate -i -- time nix build -L 'github:wolfgangwalther/nixpkgs/postgresql-outputs#postgresql' --keep-going
> caffeinate -i -- time nix build -L 'github:wolfgangwalther/nixpkgs/postgresql-outputs#postgresql_jit' --keep-going
> ```

I might have hit a preexisting issue with `cctools`, and something is causing `llvm` to rebuild, which I was not expecting (I've filled the scrollback so I can't check which is building now). If the builds don't finish soon, it will likely be Monday before I can get back to them.

(The `caffeinate` is there to prevent the system from sleeping; the `time` call is more for my curiousity.)
