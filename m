From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: samba build hangs/deadlocks for i686-linux
Date: Fri, 16 Feb 2024 23:11:01 +0000
Message-ID: <287339.c1949465433@nixpkgs.nixlore.dev>
In-Reply-To: <287339@nixpkgs.nixlore.dev>
References: <287339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287339#issuecomment-1949465433
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workaround to pass `-j 1` to `waf configure` seems to work. And fun fact: we already have a similar hack for 32-bit arm:

```nix
  ] ++ optionals stdenv.isAarch32 [
    # https://bugs.gentoo.org/683148
    "--jobs 1"
  ];
```

I'll try to extend it to all 32-bit systems.
