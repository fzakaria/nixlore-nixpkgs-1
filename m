From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ps3-disc-dumper: 3.2.3 -> 4.2.5, .NET 6 -> 9
Date: Fri, 13 Dec 2024 15:14:59 +0000
Message-ID: <361506.rc1884085581@nixpkgs.nixlore.dev>
In-Reply-To: <361506.patch.540c7a13c20b@nixpkgs.nixlore.dev>
References: <361506@nixpkgs.nixlore.dev> <361506.patch.540c7a13c20b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361506#discussion_r1884085581
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ps/ps3-disc-dumper/update.sh b/pkgs/by-name/ps/ps3-disc-dumper/update.sh
> @@ -0,0 +1,6 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell --pure -i bash -p bash nix nix-update git cacert
> +set -eo pipefail
> +
> +nix-update ps3-disc-dumper
> +$(nix-build . -A ps3-disc-dumper.fetch-deps --no-out-link)

Can we do the `prev_version` thing here to skip `fetch-deps`?

I'd love to make `buildDotnetModule` automatically wrap `updateScript` to do this, but I haven't had time to work on it yet.

ref:

```sh
    prev_version=$(nix eval --raw -f. lumafly.version)
    nix-update lumafly
    [[ $(nix eval --raw -f. lumafly.version) == "$prev_version" ]] ||
      $(nix-build . -A lumafly.fetch-deps --no-out-link)
```
