From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wolfram-notebook: Qt issued a fatal error: Cannot find libdbus-1 in your system to resolve symbol 'dbus_get_local_machine_id'.
Date: Sun, 07 Jan 2024 08:00:28 +0000
Message-ID: <279311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279311
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Cannot use the script [`wolfram-notebook`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/science/math/wolfram-engine/notebook.nix) due to this error:
Console output
```
[W 2024-01-06 23:51:05.231 ServerApp] A `_jupyter_server_extension_points` function was not found in jupyter_lsp. Instead, a `_jupyter_server_extension_paths` function was found and will be used for now. This function name will be deprecated in future releases of Jupyter Server.
[W 2024-01-06 23:51:05.491 ServerApp] A `_jupyter_server_extension_points` function was not found in notebook_shim. Instead, a `_jupyter_server_extension_paths` function was found and will be used for now. This function name will be deprecated in future releases of Jupyter Server.
[I 2024-01-06 23:51:05.492 ServerApp] jupyter_lsp | extension was successfully linked.
[I 2024-01-06 23:51:05.496 ServerApp] jupyter_server_terminals | extension was successfully linked.
[I 2024-01-06 23:51:05.499 ServerApp] jupyterlab | extension was successfully linked.
[I 2024-01-06 23:51:05.503 ServerApp] notebook | extension was successfully linked.
[I 2024-01-06 23:51:05.655 ServerApp] notebook_shim | extension was successfully linked.
[W 2024-01-06 23:51:05.666 ServerApp] All authentication is disabled.  Anyone who can connect to this server will be able to run code.
[I 2024-01-06 23:51:05.667 ServerApp] notebook_shim | extension was successfully loaded.
[I 2024-01-06 23:51:05.669 ServerApp] jupyter_lsp | extension was successfully loaded.
[I 2024-01-06 23:51:05.670 ServerApp] jupyter_server_terminals | extension was successfully loaded.
[I 2024-01-06 23:51:05.671 LabApp] JupyterLab extension loaded from /nix/store/zc8r229gdgb5i3k2yvqbkd9vnwyz6ccw-python3-3.11.6-env/lib/python3.11/site-packages/jupyterlab
[I 2024-01-06 23:51:05.671 LabApp] JupyterLab application directory is /nix/store/zc8r229gdgb5i3k2yvqbkd9vnwyz6ccw-python3-3.11.6-env/share/jupyter/lab
[I 2024-01-06 23:51:05.671 LabApp] Extension Manager is 'pypi'.
[I 2024-01-06 23:51:05.673 ServerApp] jupyterlab | extension was successfully loaded.
[I 2024-01-06 23:51:05.705 ServerApp] notebook | extension was successfully loaded.
[I 2024-01-06 23:51:05.705 ServerApp] Serving notebooks from local directory: /home/ulysses/data/jupyter
[I 2024-01-06 23:51:05.705 ServerApp] Jupyter Server 2.12.1 is running at:
[I 2024-01-06 23:51:05.705 ServerApp] http://localhost:8888/tree
[I 2024-01-06 23:51:05.705 ServerApp]     http://127.0.0.1:8888/tree
[I 2024-01-06 23:51:05.705 ServerApp] Use Control-C to stop this server and shut down all kernels (twice to skip confirmation).
[I 2024-01-06 23:51:05.925 ServerApp] Skipped non-installed server(s): bash-language-server, dockerfile-language-server-nodejs, javascript-typescript-langserver, jedi-language-server, julia-language-server, pyright, python-language-server, python-lsp-server, r-languageserver, sql-language-server, texlab, typescript-language-server, unified-language-server, vscode-css-languageserver-bin, vscode-html-languageserver-bin, vscode-json-languageserver-bin, yaml-language-server
[I 2024-01-06 23:51:20.729 ServerApp] Kernel started: e65d71b4-bfe1-41b1-bb1c-30cfcf519b39
Qt issued a fatal error: Cannot find libdbus-1 in your system to resolve symbol 'dbus_get_local_machine_id'.

Qt tried to load plugins from:
/nix/store/ny1n0rr33hxash4p594sz2z1yfmv7r94-wolfram-engine-13.3.0/libexec/WolframEngine/SystemFiles/Libraries/Linux-x86-64/Qt/plugins
/nix/store/ny1n0rr33hxash4p594sz2z1yfmv7r94-wolfram-engine-13.3.0/libexec/WolframEngine/SystemFiles/FrontEnd/Binaries/Linux-x86-64

Mathematica was installed in /nix/store/ny1n0rr33hxash4p594sz2z1yfmv7r94-wolfram-engine-13.3.0/libexec/WolframEngine
/nix/store/ny1n0rr33hxash4p594sz2z1yfmv7r94-wolfram-engine-13.3.0/libexec/WolframEngine/Executables/WolframPlayer: line 154: 878952 Aborted                 (core dumped) "${MathematicaFE}" ${MESA_FLAG} -topDirectory "${TopDirectory}" "$@"
```
Tried to resolve with `nix-shell -p dbus.lib` with no luck.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `wolfram-engine` by adding it to user packages in `configuration.nix`. Check that it works correctly (I can use `wolframscript` and use my developer license).
2. Run `nix-shell -p wolfram-notebook`, and run `wolfram-notebook` inside.
3. In Jupyter notebook's web UI, create a new notebook and select `Wolfram Language 13.3.0` as the kernel (optionally, also check that Python 3 kernel works).

### Expected behavior

### Screenshots

### Additional context

### Notify maintainers

@fedeinthemix

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 23.11 (Tapir), 23.11.2561.b0b2c5445c64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279311
