From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.elvia: init at 0.1.0
Date: Thu, 15 May 2025 16:37:50 +0000
Message-ID: <407320.r2844379568@nixpkgs.nixlore.dev>
In-Reply-To: <407320@nixpkgs.nixlore.dev>
References: <407320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407320#pullrequestreview-2844379568
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Have you tried building the attribute that your commit references? Because that cannot possibly work.


```
❯ nix build .#pythonPackages.elvia
error:
       … in the condition of the assert statement
         at /nix/store/jagxcgcngczdxv8z17vfrly9kbqx50h1-source/lib/customisation.nix:419:9:
          418|       drvPath =
          419|         assert condition;
             |         ^
          420|         drv.drvPath;

       … in the left operand of the OR (||) operator
         at /nix/store/jagxcgcngczdxv8z17vfrly9kbqx50h1-source/pkgs/development/interpreters/python/passthrufun.nix:45:17:
           44|                 valid value
           45|                 || throw "${name} should use `buildPythonPackage` or `toPythonModule` if it is to be part of the Python packages set."
             |                 ^
           46|               ) { } value

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package ‘python-2.7.18.8’ in /nix/store/jagxcgcngczdxv8z17vfrly9kbqx50h1-source/pkgs/development/interpreters/python/cpython/2.7/default.nix:401 is marked as insecure, refusing to evaluate.
```

You want `python3Packages` instead.
