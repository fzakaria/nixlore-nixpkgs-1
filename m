From: "accelbread" <accelbread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: assert that only one of the *Support arguments is true
Date: Thu, 28 Dec 2023 20:45:58 +0000
Message-ID: <275807.c1871478992@nixpkgs.nixlore.dev>
In-Reply-To: <275807@nixpkgs.nixlore.dev>
References: <275807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275807#issuecomment-1871478992
X-GitHub-Login: accelbread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks setting `nixpkgs.config.rocmSupport` to `true`.

The assert is hit as `openblasSupport` is `true` as well.

Previously one could override the package to set `openblasSupport` to `false` to build with rocm. For example with:

```nix
final: prev: {
  llama-cpp = prev.llama-cpp.override {
    openblasSupport = !final.config.rocmSupport;
  };
}
```

This now errors since while the overridden package should be correct, the assert is tripped for `prev.llama-cpp` which has default `openblasSupport` as `true` and `rocmSupport` as `true` from `nixpkgs.config.rocmSupport`.

The package probably should not set `openblasSupport` to `true` if rocm or cuda is enabled though.
