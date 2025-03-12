From: "0xTheFr34k" <0xTheFr34k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] exegol: 4.3.9 -> 4.3.10
Date: Wed, 12 Mar 2025 13:46:35 +0000
Message-ID: <389092.c2717941861@nixpkgs.nixlore.dev>
In-Reply-To: <389092@nixpkgs.nixlore.dev>
References: <389092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389092#issuecomment-2717941861
X-GitHub-Login: 0xTheFr34k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build error:
> 
> ```shell
> > Running phase: pythonRuntimeDepsCheckHook
> > Executing pythonRuntimeDepsCheck
> > Checking runtime dependencies for exegol-4.3.10-py3-none-any.whl
> >   - tzlocal not installed
> ```
> 
> This needs python3Packages.tzlocal in its dependencies.
> 
> Remember to build your package before submitting a PR: `nix-build -A python312Packages.exegol`
> 
> Also, remember to run `nixpkgs-review` per CONTRIBUTING.md: `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD --print-result"`

I tried nix-build -A exegol and it works fine also nixpkgs-review fails with error : error: a 'aarch64-darwin' with features {} is required to build '/nix/store/qivibzrcmkxsprbg1y494s964f7qgca4-exegol-4.3.10.drv', but I am a 'x86_64-linux' with features {benchmark, big-parallel, kvm, nixos-test}
 i think i need some sort of emulation for the other archs
