From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lumafly: use dotnet sdk 9 as sdk 7 has been marked insecure
Date: Wed, 11 Dec 2024 10:21:53 +0000
Message-ID: <360640.r2495008240@nixpkgs.nixlore.dev>
In-Reply-To: <360640@nixpkgs.nixlore.dev>
References: <360640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360640#pullrequestreview-2495008240
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Sorry for bothering again with extra nits and suggestions, again feel free to ignore:
- you could add an `passthru.updateScript`, this should be sufficient:
```diff
#!/usr/bin/env nix-shell
#!nix-shell --pure -i bash -p bash nix nix-update git cacert
set -eo pipefail

nix-update lumafly
$(nix-build . -A lumafly.fetch-deps --no-out-link)
```
