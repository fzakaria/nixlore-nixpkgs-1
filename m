From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meteor: fix error detecting glibc/musl
Date: Fri, 13 Dec 2024 19:40:32 +0000
Message-ID: <357883.c2542149650@nixpkgs.nixlore.dev>
In-Reply-To: <357883@nixpkgs.nixlore.dev>
References: <357883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357883#issuecomment-2542149650
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Found that it uses [detect-libc package](https://github.com/lovell/detect-libc/blob/88df1a5950bf3cd9bffa1e0137ab6471c4546118/lib/detect-libc.js), which doesn't seem to work well on nixos

It seems to run the following two commands:

```
getconf GNU_LIBC_VERSION
ldd --version 2>&1
```

Can we instead make sure those are available in nativeBuildInputs, so that they can be called?
