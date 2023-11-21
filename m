From: "suntropez" <suntropez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: poetry with python 3.8 `sphinx-7.2.6 not supported for interpreter python3.8`
Date: Tue, 21 Nov 2023 01:41:23 +0000
Message-ID: <268731.c1820078055@nixpkgs.nixlore.dev>
In-Reply-To: <268731@nixpkgs.nixlore.dev>
References: <268731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268731#issuecomment-1820078055
X-GitHub-Login: suntropez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pip itself depends on it though. Should something be done about that, like a constraint somewhere?

```
nix-repl> python38Packages.pip
error:
       … while evaluating the attribute 'drvPath'

         at /nix/store/457aqsrnk6hylbx9wf0m2xi0j9bpxx49-nixpkgs/nixpkgs/lib/customisation.nix:249:7:

          248|     in commonAttrs // {
          249|       drvPath = assert condition; drv.drvPath;
             |       ^
          250|       outPath = assert condition; drv.outPath;

       … while evaluating the attribute 'drvPath'

         at /nix/store/457aqsrnk6hylbx9wf0m2xi0j9bpxx49-nixpkgs/nixpkgs/lib/customisation.nix:249:7:

          248|     in commonAttrs // {
          249|       drvPath = assert condition; drv.drvPath;
             |       ^
          250|       outPath = assert condition; drv.outPath;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: sphinx-7.2.6 not supported for interpreter python3.8
```
