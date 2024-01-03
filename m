From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chain python.withPackages calls
Date: Wed, 03 Jan 2024 00:36:13 +0000
Message-ID: <276983.c1874725102@nixpkgs.nixlore.dev>
In-Reply-To: <276983@nixpkgs.nixlore.dev>
References: <276983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276983#issuecomment-1874725102
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a false eureka moment but this seems to work
```
with import ./. {};
let
  pyEnv = python3.withPackages(ps: [ ps.scipy ]);

  pyEnv4 = pyEnv.override(prev: {
    extraLibs = prev.extraLibs ++ [ pyEnv.python.pkgs.accupy ];
  });
in
  pyEnv4

```
