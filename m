From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Radicle-cli: 0.6.1 -> 1.0.0-rc8
Date: Sun, 05 May 2024 14:28:17 +0000
Message-ID: <301511.c2094831181@nixpkgs.nixlore.dev>
In-Reply-To: <301511@nixpkgs.nixlore.dev>
References: <301511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301511#issuecomment-2094831181
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Binaries produced by this derivation do not report the version like upstream expects (e.g. when reporting a bug).

```
$ ./result/bin/rad version
rad pre-release (unknown)
$ ./result/bin/rad debug | jq -r '.radVersion'
pre-release
```

My conflicting PR has a fix for this, [setting `RADICLE_VERSION`](https://github.com/NixOS/nixpkgs/pull/309050/files#diff-0629dcd6451247ef192e1aa0eb390a6d8ce64612b8974870e1b900ef91d1c47dR14).

See also ofborg failure: https://github.com/NixOS/nixpkgs/pull/301511/checks?check_run_id=24594513497
