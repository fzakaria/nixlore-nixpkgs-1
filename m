From: "LuminarLeaf" <LuminarLeaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker `--gpus all` hangs due to segfault in ibnvidia-container.so while `--device nvidia.com/gpu=all` is fine?
Date: Sun, 26 Jan 2025 17:56:07 +0000
Message-ID: <371527.c2614527941@nixpkgs.nixlore.dev>
In-Reply-To: <371527@nixpkgs.nixlore.dev>
References: <371527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371527#issuecomment-2614527941
X-GitHub-Login: LuminarLeaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> docker: Error response from daemon: failed to create task for container: failed to create shim task: OCI runtime create failed: runc create failed: unable to start container process: error during container init: error running prestart hook #0: exit status 127, stdout: , stderr: Auto-detected mode as 'legacy'
> /nix/store/z2l62622x0ybdr8i1qvngszmx23xnlvn-libnvidia-container-1.17.2/bin/nvidia-container-cli: error while loading shared libraries: libnvidia-container.so.1: cannot open shared object file: No such file or directory: unknown.
> ```

Facing the same issue

```
~ ❱ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.9, NixOS, 25.05 (Warbler), 25.05.20250114.eb62e6a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/xb4yfxa32hsjpincdgjv7xdq9kyys8l9-source`
```
[config](https://github.com/LuminarLeaf/arboretum)
