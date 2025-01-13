From: "Rubikoid" <Rubikoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker `--gpus all` hangs due to segfault in ibnvidia-container.so while `--device nvidia.com/gpu=all` is fine?
Date: Mon, 13 Jan 2025 14:27:24 +0000
Message-ID: <371527.c2587250519@nixpkgs.nixlore.dev>
In-Reply-To: <371527@nixpkgs.nixlore.dev>
References: <371527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371527#issuecomment-2587250519
X-GitHub-Login: Rubikoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Faced the same issue.

Had `--gpus all`, after updating from `nixpkgs/23e89b7da85c3640bbc2173fe04f4bd114342367` to `nixpkgs/ed4a395ea001367c1f13d34b1e01aa10290f67d6` running `docker run --rm -it --gpus all ubuntu:latest nvidia-smi` results in the next error
```
docker: Error response from daemon: failed to create task for container: failed to create shim task: OCI runtime create failed: runc create failed: unable to start container process: error during container init: error running prestart hook #0: exit status 127, stdout: , stderr: Auto-detected mode as 'legacy'
/nix/store/z2l62622x0ybdr8i1qvngszmx23xnlvn-libnvidia-container-1.17.2/bin/nvidia-container-cli: error while loading shared libraries: libnvidia-container.so.1: cannot open shared object file: No such file or directory: unknown.
```
