From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua-language-server: 3.7.0 -> 3.7.3
Date: Sun, 19 Nov 2023 20:49:10 +0000
Message-ID: <267052.c1817973423@nixpkgs.nixlore.dev>
In-Reply-To: <267052@nixpkgs.nixlore.dev>
References: <267052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267052#issuecomment-1817973423
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s probably #166205. The following workaround usually works:

```nix
  # Work around https://github.com/NixOS/nixpkgs/issues/166205.
  env = lib.optionalAttrs stdenv.cc.isClang {
    NIX_LDFLAGS = "-l${stdenv.cc.libcxx.cxxabi.libName}";
  };
```
