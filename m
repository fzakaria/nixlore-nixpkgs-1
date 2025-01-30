From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.torch[-bin]: 2.5.1 -> 2.6.0
Date: Thu, 30 Jan 2025 14:55:40 +0000
Message-ID: <377785.c2624721749@nixpkgs.nixlore.dev>
In-Reply-To: <377785@nixpkgs.nixlore.dev>
References: <377785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377785#issuecomment-2624721749
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `libcusparseLt.so` is now a hard dependency:
```
error: auto-patchelf could not satisfy dependency libcusparseLt.so.0 wanted by /nix/store/1lr2jw9kl3p1kkjshz7ihs8mwgvw556i-python3.12-torch-2.6.0/lib/python3.12/site-packages/torch/lib/libtorch_cuda.so
```

If I understand correctly, we need to wait for https://github.com/NixOS/nixpkgs/pull/306172.
See https://github.com/NixOS/nixpkgs/issues/270446.
