From: "kpcyrd" <kpcyrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustls-ffi: 0.10.0 -> 0.13.0
Date: Mon, 13 May 2024 21:19:27 +0000
Message-ID: <305391.c2108818388@nixpkgs.nixlore.dev>
In-Reply-To: <305391@nixpkgs.nixlore.dev>
References: <305391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305391#issuecomment-2108818388
X-GitHub-Login: kpcyrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've resolved the merge conflict in `pkgs/tools/networking/curl/default.nix` like so:
```nix
  patches = lib.optionals (lib.versionOlder finalAttrs.version "8.7.2") [
    # https://github.com/curl/curl/pull/13219
    # https://github.com/newsboat/newsboat/issues/2728
    ./8.7.1-compression-fix.patch
  ] ++ lib.optionals (rustlsSupport && lib.versionOlder finalAttrs.version "8.7.2") [
    # https://github.com/curl/curl/issues/13200 and https://github.com/curl/curl/issues/13248
    ./rustls-build-fix.patch
  ];
```

The rebased commit can also be found at e727f6099ebd3c01f36aa5e77f861364c6ad199c.
