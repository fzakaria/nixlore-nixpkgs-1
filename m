From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcalc: fix clang-19 build
Date: Thu, 02 Jan 2025 12:16:38 +0000
Message-ID: <370176.c2567688471@nixpkgs.nixlore.dev>
In-Reply-To: <370176@nixpkgs.nixlore.dev>
References: <370176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370176#issuecomment-2567688471
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this builds for both platforms:

```
  env.NIX_CFLAGS_COMPILE = toString [
    "-D_GLIBCXX_COMPLEX"
    "-D_LIBCPP_COMPLEX"
    "-D_LIBCPP___FWD_COMPLEX_H"
  ];

```

I could make the conditional on `stdenv.cc.libcxx != null` or just leave them both. I don't think it will hurt to just leave them all in.
