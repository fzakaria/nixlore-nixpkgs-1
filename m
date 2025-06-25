From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mdslides: fails on missing reveal.js
Date: Wed, 25 Jun 2025 10:25:57 +0000
Message-ID: <419833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419833
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

trying `mdslides` with default options seems to error out for me.

### Steps to reproduce

- `wget https://raw.githubusercontent.com/dadoomer/markdown-slides/refs/heads/master/example/presentation.md`
- `mdslides presentation.md`

### Expected behaviour

no error

### Screenshots

_No response_

### Relevant log output
```console
Traceback (most recent call last):
  File "/nix/store/lqgxmahwpx0lvpydb9m4ri37bln4la0i-mdslides-unstable-2022-12-15/bin/.mdslides-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/lqgxmahwpx0lvpydb9m4ri37bln4la0i-mdslides-unstable-2022-12-15/lib/python3.12/site-packages/mdslides/__main__.py", line 265, in main
    build_slides(
  File "/nix/store/lqgxmahwpx0lvpydb9m4ri37bln4la0i-mdslides-unstable-2022-12-15/lib/python3.12/site-packages/mdslides/__main__.py", line 168, in build_slides
    shutil.copytree(revealjs_origin, revealjs_dir)
  File "/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.12/shutil.py", line 598, in copytree
    with os.scandir(src) as itr:
         ^^^^^^^^^^^^^^^
FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/lqgxmahwpx0lvpydb9m4ri37bln4la0i-mdslides-unstable-2022-12-15/lib/python3.12/site-packages/mdslides/reveal.js'
```
### Additional context

is this intended to require a flag like `-i`?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.33, NixOS, 25.11 (Xantusia), 25.11pre816148.c539ae8d21e4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/kiara/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/kiara/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/kiara/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/kiara/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/3bpcfg9842vvcka9g4rb6ab600j0yxmj-lix-2.91.1/share`
 - nixpkgs: `/nix/store/khwvbc77yyab77ncwhynjrz5ni590ih1-source`

### Notify maintainers

cc @qjoly

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

_No response_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/419833
