From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bezier: init at 2024.6.20
Date: Wed, 09 Apr 2025 20:45:02 +0000
Message-ID: <396039.c2790958414@nixpkgs.nixlore.dev>
In-Reply-To: <396039@nixpkgs.nixlore.dev>
References: <396039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396039#issuecomment-2790958414
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, Gcc14 changes make this a build failure on linux (`-Wincompatible-pointer-types`), can be bodged witrh the following:

```nix
  env.NIX_CFLAGS_COMPILE = toString [
    "-Wno-error=incompatible-pointer-types"
  ];
```

Also you might want to set `BEZIER_IGNORE_VERSION_CHECK` so it doesn't check the python version explicitly, it seems to complain about that too.
