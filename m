From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Tue, 06 Aug 2024 17:00:50 +0000
Message-ID: <332699.rc1705859575@nixpkgs.nixlore.dev>
In-Reply-To: <332699.rc1705830840@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.rc1705830840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1705859575
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taler-wallet-core/package.nix b/pkgs/by-name/ta/taler-wallet-core/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +
> +  # Use a fake git?
> +  postUnpack = ''
> +    git init -b master
> +    git config user.email "root@localhost"
> +    git config user.name "root"
> +    git commit --allow-empty -m "Initial commit"
> +  '';

I suppose because the package does not build if it's not in a git dir. Here is what I get when I remove this:

```
fatal: not a git repository (or any parent up to mount point /)
Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set)
```
