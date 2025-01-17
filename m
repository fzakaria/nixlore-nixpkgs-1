From: "Interpause" <Interpause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker `--gpus all` hangs due to segfault in ibnvidia-container.so while `--device nvidia.com/gpu=all` is fine?
Date: Fri, 17 Jan 2025 13:26:16 +0000
Message-ID: <371527.c2598366214@nixpkgs.nixlore.dev>
In-Reply-To: <371527@nixpkgs.nixlore.dev>
References: <371527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371527#issuecomment-2598366214
X-GitHub-Login: Interpause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Faced the same issue.
> 
> Had `--gpus all`, after updating from `nixpkgs/23e89b7da85c3640bbc2173fe04f4bd114342367` to `nixpkgs/ed4a395ea001367c1f13d34b1e01aa10290f67d6` running `docker run --rm -it --gpus all ubuntu:latest nvidia-smi` results in the next error
> 
> ```
> docker: Error response from daemon: failed to create task for container: failed to create shim task: OCI runtime create failed: runc create failed: unable to start container process: error during container init: error running prestart hook #0: exit status 127, stdout: , stderr: Auto-detected mode as 'legacy'
> /nix/store/z2l62622x0ybdr8i1qvngszmx23xnlvn-libnvidia-container-1.17.2/bin/nvidia-container-cli: error while loading shared libraries: libnvidia-container.so.1: cannot open shared object file: No such file or directory: unknown.
> ```

Can confirm error has evolved to the above on:

- system: `"x86_64-linux"`
- host os: `Linux 6.12.9, NixOS, 25.05 (Warbler), 25.05beta738172.eb62e6aa39ea`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.24.11`
- channels(root): `"nixos"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
