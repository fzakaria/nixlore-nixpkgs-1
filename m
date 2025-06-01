From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] keymapp: 1.3.6 -> 1.3.7; add darwin platform
Date: Sun, 01 Jun 2025 20:23:29 +0000
Message-ID: <402237.c2927843169@nixpkgs.nixlore.dev>
In-Reply-To: <402237@nixpkgs.nixlore.dev>
References: <402237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402237#issuecomment-2927843169
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. I changed `src.hash` to `lib.fakeHash` in the `keymapp` package
2. then ran `nix build .#keymapp` on both `master` and `unstable`

The build error reports the hash it got and that is the same as the one committed.

The same hash, i.e. `sha256-H6xRau7pWuSF5Aa6lblwi/Lg5KxC+HM3rtUMjX+hEE8=` is also reported by nix-prefetch-url:

```
nix-prefetch-url --type sha256 "https://web.archive.org/web/20250520135916/https://oryx.nyc3.cdn.digitaloceanspaces.com/keymapp/keymapp-latest.dmg" \
| xargs nix hash to-sri --type sha256
```
