From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `ollama` fails to launch CUDA runner with `libcublas.so` not found
Date: Mon, 16 Sep 2024 19:57:36 +0000
Message-ID: <342385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342385
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running `ollama` fails when launching the `cuda_v12` runner: `/tmp/ollama1145927013/runners/cuda_v12/ollama_llama_server: error while loading shared libraries: libcublas.so.12: cannot open shared object file: No such file or directory`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `ollama` with `nixpkgs.config.cudaSupport = true;`
2. Launch the server
3. Run a model and observe that it fails

### Expected behavior
Either `/run/opengl-driver/lib` should contain `libcublas.so.12`, or the `ollama` wrapper should add wherever `libcublas.so` is to `LD_LIBRARY_PATH`.

### Additional context

When starting, `ollama` also prints this warning: `level=WARN source=gpu.go:669 msg="unable to locate gpu dependency libraries"`.

I have 2x Quadro P5000s, using the closed drivers since open doesn't support them.

### Notify maintainers

@abysssol
@dit7ya
@elohmeier
@RoyDubnium

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.9-xanmod1, NixOS, 24.11 (Vicuna), 24.11.20240916.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.92.0-dev-pre20240813-f9a3bf6
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/mitchell/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/mitchell/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/mitchell/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/mitchell/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/3g6dv1l653bmhahjy7s2kbfdngbdv95m-lix-2.92.0-dev-pre20240813-f9a3bf6/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/bvr0ffimf1a2fwq0cgnnvin94n8xwb3q-ix4ysi12wciad08x6vskj6gq3r7i266a-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342385
