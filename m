From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] casadi: build on darwin
Date: Tue, 13 Aug 2024 15:50:51 +0000
Message-ID: <333314.c2286582866@nixpkgs.nixlore.dev>
In-Reply-To: <333314@nixpkgs.nixlore.dev>
References: <333314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333314#issuecomment-2286582866
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand why nixpkgs-review does not list casadi on aarch64-darwin, but everything seems fine.

That's indeed very peculiar.. The ofborg build attempts of the relevant attributes on `x86_64-darwin` were all successful, and for `aarch64-linux` they don't appear as green, and it is not fully clear to me why:

```
error: 1 dependencies of derivation '/nix/store/dwicrqshl3nmw9qc6jxaf0ksrji02smc-casadi-3.6.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/006w9vz1914vyigmnaj31ks8vhnmml2h-pinocchio-3.1.0.drv' failed to build
error: build of '/nix/store/006w9vz1914vyigmnaj31ks8vhnmml2h-pinocchio-3.1.0.drv', '/nix/store/dwicrqshl3nmw9qc6jxaf0ksrji02smc-casadi-3.6.6.drv' failed
```

Also, `hydra-check casadi --arch aarch64-linux` doesn't return any URL.. meaning that it could be an issue with any `aarch64-` platform and this derivation. I'd try to set `platforms = lib.platforms.all` and see what ofborg does with that. In anycase, the PR is generally ready IMO.
