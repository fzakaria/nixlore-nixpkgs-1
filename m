From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare/get-nixos-module-maintainers.nix: init
Date: Sat, 07 Jun 2025 17:41:53 +0000
Message-ID: <413097.c2952798470@nixpkgs.nixlore.dev>
In-Reply-To: <413097@nixpkgs.nixlore.dev>
References: <413097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413097#issuecomment-2952798470
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR originally targeted `maintainers/`. But the scope has now crept from moving it to `ci/`, to now fully integrating it with the GHA flow? I leave that for a followup PR.

> I'm not sure what the intent of a standalone script to get the maintainers is. We want to integrate this into CI, right?
>
> If so, this should be part of `ci/eval/compare/maintainers.nix`, not something separate. [...]

> [...] The intent to add a `module-list.nix` check was to prevent the CI job from failing - what's the alternative?

The shebang-script form and it being used in CI is not mutually exclusive. In its current form you can both use it locally from the shell and in CI via `import`. If you only map it over `import ./ci/eval/compare/get-nixos-module-maintainers.nix` you don't even need the check:

```shell
nix eval --file default.nix  --apply 'pkgs_: let pkgs = pkgs_ {}; moduleList = import ./nixos/modules/module-list.nix; evalModule = import ./ci/eval/compare/get-nixos-module-maintainers.nix; inherit (pkgs) lib; in lib.map (moduleFname: { inherit moduleFname; meta = if lib.isPath moduleFname then evalModule { inherit pkgs lib moduleFname; } else null;}) moduleList' --json  | jq .
```

output: https://gist.github.com/pbsds/ffc6a2b70d7c79fda9ef0c786f7c6ebe

_(i had to apply https://github.com/NixOS/nixpkgs/pull/413092 in this branch for it to eval)_
