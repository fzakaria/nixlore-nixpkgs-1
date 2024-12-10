From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kryptor: .NET 6 -> 8
Date: Tue, 10 Dec 2024 00:26:34 +0000
Message-ID: <363629.rc1876970770@nixpkgs.nixlore.dev>
In-Reply-To: <363629.patch.2d8de12e2d4c@nixpkgs.nixlore.dev>
References: <363629@nixpkgs.nixlore.dev> <363629.patch.2d8de12e2d4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363629#discussion_r1876970770
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kryptor/update.sh b/pkgs/by-name/kr/kryptor/update.sh
> @@ -0,0 +1,6 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell --pure -i bash -p bash nix nix-update git cacert
> +set -euo pipefail
> +
> +nix-update kryptor

If you like, you could use `"$UPDATE_NIX_ATTR_PATH"` here, and on the next line.

Some packages even do something like:

```
attr="${UPDATE_NIX_ATTR_PATH:-kryptor}"
```

to keep the script working when called directly.

It's only helpful if someone makes an overridden version of the package at another attribute path, so it's up to you whether you think it's worth it.
