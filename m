From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.torch: mark as broken on x86_64-darwin
Date: Thu, 02 Jan 2025 17:11:26 +0000
Message-ID: <370299.c2568100534@nixpkgs.nixlore.dev>
In-Reply-To: <370299@nixpkgs.nixlore.dev>
References: <370299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370299#issuecomment-2568100534
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fine by me, but the error looks like it just needs another `-Wno-error`:

```
/tmp/nix-build-python3.12-torch-2.5.1.drv-1/pytorch/third_party/fbgemm/src/FbgemmI8Spmdm.cc:86:32: error: variable length arrays in C++ are a Clang extension [-Werror,-Wvla-cxx-extension]
   86 |   alignas(64) uint8_t A_buffer[K * 32];
```

Preferably behind a `optionals isLLVM` guard.

My guess is that this is a clang-specific branch, since we only see this error on darwin. And if it's a clang branch, then "this is a clang extension" is a "duh" of an error
