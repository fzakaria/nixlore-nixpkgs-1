From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: elaborate properly with non-matching system / config / parsed args
Date: Mon, 02 Dec 2024 16:50:40 +0000
Message-ID: <351608.c2512142720@nixpkgs.nixlore.dev>
In-Reply-To: <351608@nixpkgs.nixlore.dev>
References: <351608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351608#issuecomment-2512142720
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you got here after the latest bump introduced you to this error:
```
       error: attribute 'system' missing
       at /nix/store/${nipkxgs}-source/lib/systems/default.nix:81:57:
           80|       # Prefer to parse `config` as it is strictly more informative.
           81|       parsed = parse.mkSystemFromString (args.config or allArgs.system);
```

You probably have a `parsed = stdenv.hostPlatform.parsed // { ... }`, that needs to become `config = lib.systems.parse.tripleFromSystem (stdenv.hostPlatform.parsed // { ... })`
