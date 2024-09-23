From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmt: fix build
Date: Mon, 23 Sep 2024 14:26:29 +0000
Message-ID: <343919.r2322359193@nixpkgs.nixlore.dev>
In-Reply-To: <343919@nixpkgs.nixlore.dev>
References: <343919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343919#pullrequestreview-2322359193
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build is failing on `aarch64-darwin` due to

```
  /tmp/nix-build-gmt-6.5.0.drv-1/source/src/gmt_vector.c:1373:2: warning: call to undeclared function 'dgemm_'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
          dgemm_ ((const char * _Nonnull)"t", (const char * _Nonnull)tr,
          ^
  /tmp/nix-build-gmt-6.5.0.drv-1/source/src/gmt_vector.c:1374:20: error: unknown type name '__LAPACK_int'
              (const __LAPACK_int * _Nonnull)&na, (const __LAPACK_int * _Nonnull)&nb, (const __LAPACK_int * _Nonnull)&nc,
```

haven't found a solution yet, will continue investigating.

In the meantime please find below a few other suggestions for improvement.
