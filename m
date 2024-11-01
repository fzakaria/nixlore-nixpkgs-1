From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: set up sandboxing
Date: Fri, 01 Nov 2024 14:52:03 +0000
Message-ID: <344925.rc1825913606@nixpkgs.nixlore.dev>
In-Reply-To: <344925.patch.70a6092f1e77@nixpkgs.nixlore.dev>
References: <344925@nixpkgs.nixlore.dev> <344925.patch.70a6092f1e77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344925#discussion_r1825913606
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -364,6 +364,23 @@ postgresql.withJIT.pname
> [...]
> +
> +* Memory pages must not be both writable and executable (this only applies to non-JIT setups).
> +* A system call filter (see {manpage}`systemd.exec(5)` for details on `@system-service`).
> +* A stricter default UMask (`0027`).
> +* Only sockets of type `AF_INET`/`AF_INET6`/`AF_NETLINK`/`AF_UNIX` allowed.
> +* Restricted filesystem access (private `/tmp`, most of the file-system hierachy is mounted read-only, only process directories in `/proc` that are owned by the same user).
> +
> +Extensions from `nixpkgs` automatically adjust these settings if needed. If an extension

> Extensions from `nixpkgs` automatically adjust these settings if needed.

Is this really happening?
