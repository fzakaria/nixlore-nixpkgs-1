From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e3-core: init at 22.3.1
Date: Fri, 24 Nov 2023 22:00:07 +0000
Message-ID: <267758.r1748446523@nixpkgs.nixlore.dev>
In-Reply-To: <267758@nixpkgs.nixlore.dev>
References: <267758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267758#pullrequestreview-1748446523
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 267758` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- python310Packages.e3-core
- python310Packages.e3-core.dist
- python311Packages.e3-core
- python311Packages.e3-core.dist

@ofborg build python310Packages.e3-core

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden
- [x] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored

---

The binaries in `lib/python3.10/site-packages/e3/os/data/` don't seem to be patched, but they are also not dynamic executables so it should be fine.

---

`e3-sandbox` seems to have an issue when run, but this error should also be present upstream considering it is erroneous use of argparse.
```
$ results/python311Packages.e3-core/bin/e3-sandbox -v
DEBUG    found extension EntryPoint(name='create', value='e3.anod.sandbox.action:SandBoxCreate', group='e3.anod.sandbox.sandbox_action')
DEBUG    found extension EntryPoint(name='exec', value='e3.anod.sandbox.action:SandBoxExec', group='e3.anod.sandbox.sandbox_action')
DEBUG    found extension EntryPoint(name='migrate', value='e3.anod.sandbox.migrate:SandBoxMigrate', group='e3.anod.sandbox.sandbox_action')
DEBUG    found extension EntryPoint(name='show-config', value='e3.anod.sandbox.action:SandBoxShowConfiguration', group='e3.anod.sandbox.sandbox_action')
DEBUG    sandbox action plugins loaded: create,exec,migrate,show-config
Traceback (most recent call last):
  File "/nix/store/p9zn43mykw4mm2hbxsa12mq1sjy9zzad-python3.11-e3-core-22.3.1/bin/.e3-sandbox-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/p9zn43mykw4mm2hbxsa12mq1sjy9zzad-python3.11-e3-core-22.3.1/lib/python3.11/site-packages/e3/anod/sandbox/main.py", line 75, in main
    ext[args.action].obj.run(args)
        ^^^^^^^^^^^
AttributeError: 'Namespace' object has no attribute 'action'
```
---

LGTM just a minor nit, then it should be good to go

Reviewed-by: pbsds <pbsds@users.noreply.github.com>
