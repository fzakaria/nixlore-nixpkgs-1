From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xgboost: 2.0.3 -> 2.1.1
Date: Wed, 28 Aug 2024 21:58:23 +0000
Message-ID: <334044.c2316318029@nixpkgs.nixlore.dev>
In-Reply-To: <334044@nixpkgs.nixlore.dev>
References: <334044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334044#issuecomment-2316318029
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nix-community.org/build/421650/nixlog/1

```
  find -lcudadevrt: No such file or directory

  /nix/store/x7yyxvwy1f9hlx72rzrgx069jyf7hxwr-binutils-2.42/bin/ld: cannot
  find -lcudart_static: No such file or directory

  collect2: error: ld returned 1 exit status

  # --error 0x1 --
```

xgboost needs `cudaPackages.cuda_cudart` in `buildInputs` (that propagates `cuda_cudart.static`)
