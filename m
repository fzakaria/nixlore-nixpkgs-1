From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: fix passthru when using withPackages
Date: Tue, 29 Oct 2024 18:23:46 +0000
Message-ID: <351968.c2445031245@nixpkgs.nixlore.dev>
In-Reply-To: <351968@nixpkgs.nixlore.dev>
References: <351968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351968#issuecomment-2445031245
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will not work as expected, yet, because:

```
nix-repl> (pkgs.postgresql.withPackages (ps: []))
«derivation /nix/store/k5hyfpgsvra5ahi59nb82rk1y1mfqgas-postgresql-and-plugins-17.0.drv»

nix-repl> (pkgs.postgresql.withPackages (ps: [])).withJIT
«derivation /nix/store/qa9lkfa313gsnkhlks08cxqndx8ddrz2-postgresql-jit-17.0.drv»
```

i.e. once you use `withJIT` on your "postgresql-and-plugins", you'll end up with a bare postgresql_jit, without plugins.
