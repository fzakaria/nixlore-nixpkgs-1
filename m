From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.outlines: 0.0.46 -> 0.1.4
Date: Tue, 26 Nov 2024 06:51:42 +0000
Message-ID: <357313.rc1857898054@nixpkgs.nixlore.dev>
In-Reply-To: <357313.rc1848635117@nixpkgs.nixlore.dev>
References: <357313@nixpkgs.nixlore.dev> <357313.rc1848635117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357313#discussion_r1857898054
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/outlines-core/default.nix b/pkgs/development/python-modules/outlines-core/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  cargoDeps = rustPlatform.importCargoLock {
> +    lockFile = ./Cargo.lock;
> +  };
> +
> +  postPatch = ''
> +    ls -l
> +    cat ${./Cargo.lock} > Cargo.lock
> +    ls -l

> Does it work with `-sf`?

Doesn't work, the issue is that the linked-to file is read-only. Any kind of symlink will be read-only as a result.

> If not, I would recommend just using `cp` here instead. `cat`ing a file like this is very odd

Doesn't work, because the permissions are copied and the file will be read-only. What would probably work is something like `cp --no-preserve=mode`, but at that point it's longer than using `cat`. The cat pattern is not that odd, it's used more in nixpkgs:

```
git grep "cat \$.*>"
```

It's just an easy way to recreate a file with the standard umask/uid/gid. At any rate, I changed it to `cp --no-preserve=mode`, since the intention is indeed clearer.
