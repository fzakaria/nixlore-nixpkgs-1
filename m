From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] curl: 8.5.0 -> 8.6.0, build with libpsl
Date: Fri, 09 Feb 2024 15:50:13 +0000
Message-ID: <285295.c1936166960@nixpkgs.nixlore.dev>
In-Reply-To: <285295@nixpkgs.nixlore.dev>
References: <285295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285295#issuecomment-1936166960
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same error with:

```nix
NIX_CFLAGS_COMPILE = lib.optionalString (pslSupport && stdenv.hostPlatform.isStatic)
  "-I${lib.getDev libpsl}/include -I${lib.getDev libunistring}/include -I${lib.getDev libidn2}/include";
NIX_LDFLAGS = lib.optionalString (pslSupport && stdenv.hostPlatform.isStatic)
  "-L${lib.getLib libpsl}/lib -L${lib.getLib libunistring}/lib -L${lib.getLib libidn2}/lib -lunistring -lidn2";
```

> Do you have any insight into how likely things from the curl TODO are to end up being done?

It looks like things are regularly removed from the TODO, because they've gotten implemented. I do not have a timeline or an idea how long this could take. I agree that this situation is less than ideal.

The alternative would be to skip libpsl on static builds for now.
