From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] apptainer: unbreak --nv
Date: Tue, 09 Jan 2024 02:28:40 +0000
Message-ID: <279235.rc1445562998@nixpkgs.nixlore.dev>
In-Reply-To: <279235.rc1445114775@nixpkgs.nixlore.dev>
References: <279235@nixpkgs.nixlore.dev> <279235.rc1445114775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279235#discussion_r1445562998
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/libnvidia-container/default.nix b/pkgs/applications/virtualization/libnvidia-container/default.nix

The new error from `docker run --runtime nvidia --rm ...` is

```
docker: Error response from daemon: failed to create task for container: failed to create shim task: OCI runtime create failed: /var/lib/docker/runtimes/nvidia did not terminate successfully: exit status 125: unknown.
```

The only thing I get in the journal (with `debug: true` in the `docker.daemon.settings`, and `--debug` in `runtimes.nvidia.runtimeArgs`) is a random cli tool's `--help` I think: https://gist.github.com/SomeoneSerge/e6fbe4747d7ea4f6f5de2b9477c5f6d2. I tried grepping for parts of this message (including `failed to read init pid file`) and for `/var/lib/docker/runtimes/nvidia` but found no matches in `libnvidia-container`, `nvidia-container-toolkit`, `runc`, or `moby`.

If anybody knows how to make docker, or runc, or nvidia-container-runtime write logs please say so. Otherwise I'm stuck and will probably proceed by merging just the apptainer bits
