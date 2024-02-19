From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us shows blank/transparent screen
Date: Mon, 19 Feb 2024 19:36:02 +0000
Message-ID: <289280.c1953065288@nixpkgs.nixlore.dev>
In-Reply-To: <289280@nixpkgs.nixlore.dev>
References: <289280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289280#issuecomment-1953065288
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please note that my system is flake-based, nixpkgs revision https://github.com/NixOS/nixpkgs/commit/01885a071465e223f8f68971f864b15829988504

That does not seem like the correct commit you are trying to use `zoom-us` from:
https://github.com/NixOS/nixpkgs/blob/01885a071465e223f8f68971f864b15829988504/pkgs/applications/networking/instant-messengers/zoom-us/default.nix#L53

From logs:
```text
Zoom path is: /nix/store/m59wamxazfq6aj9c4v3hin57wyc7lafy-zoom-5.17.5.2543/opt/zoom
```

Also from your logs:
```
DRI driver not from this Mesa build ('23.1.9' vs '23.3.5')
```

So you are trying to use `zoom-us` that is using `mesa` with version different from the one your system uses.
That generally does not work.
Try to use `zoom-us` from the same channel your system uses (from listed commit it seems to be `nixos-23.11`).
