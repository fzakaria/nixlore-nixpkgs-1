From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.12-mpi4py: Segmentation fault during tests
Date: Sun, 26 Jan 2025 16:06:15 +0000
Message-ID: <376970.c2614486611@nixpkgs.nixlore.dev>
In-Reply-To: <376970@nixpkgs.nixlore.dev>
References: <376970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376970#issuecomment-2614486611
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea this is only an `aarch64-darwin` issue, according to [`hydra-check`](https://github.com/nix-community/hydra-check). TBH I have no idea how to debug it. Perhaps you should open an issue upstream, and if they too have no idea what is wrong, open a PR on our end disabling the tests with:

```nix
# TODO: link to upstream issue
doCheck = stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isDarwin;
```
