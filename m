From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] exegol: 4.3.9 -> 4.3.10
Date: Wed, 12 Mar 2025 01:58:24 +0000
Message-ID: <389092.c2716183253@nixpkgs.nixlore.dev>
In-Reply-To: <389092@nixpkgs.nixlore.dev>
References: <389092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389092#issuecomment-2716183253
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build error:

```sh
> Running phase: pythonRuntimeDepsCheckHook
> Executing pythonRuntimeDepsCheck
> Checking runtime dependencies for exegol-4.3.10-py3-none-any.whl
>   - tzlocal not installed
```

This needs python3Packages.tzlocal in its dependencies.

Remember to  build your package before submitting a PR: `nix-build -A python312Packages.exegol`

Also, remember to run `nixpkgs-review` per CONTRIBUTING.md:
`nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD --print-result"`
