From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Open WebUI: Web Search use Google PSE causes core dump
Date: Wed, 10 Jul 2024 07:25:33 +0000
Message-ID: <325673.c2219754621@nixpkgs.nixlore.dev>
In-Reply-To: <325673@nixpkgs.nixlore.dev>
References: <325673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325673#issuecomment-2219754621
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those issue seems to come from OpenBlas:

```
#0  0x00007f6ac2ff60b4 gemm_driver.isra.0 (libopenblas.so.0 + 0x2060b4)
#1  0x00007f6ac2ff6513 sgemm_thread_tn (libopenblas.so.0 + 0x206513)
#2  0x00007f6ac2f111d5 sgemm_ (libopenblas.so.0 + 0x1211d5)
```

I'm pretty sure this is going to be useful for @martin-frbg, the OpenBlas maintainer.

@hauskens @luochen1990 : Can you please write down a list of steps to follow to reproduce the issue locally? I believe the Martin doesn't use Nix, so it might be useful for him to have a clear list of steps to follow in case he wants to test by himself.
