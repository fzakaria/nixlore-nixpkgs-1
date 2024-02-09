From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jaxlib-bin: use correct cuda releases
Date: Fri, 09 Feb 2024 00:30:25 +0000
Message-ID: <285037.c1935143589@nixpkgs.nixlore.dev>
In-Reply-To: <285037@nixpkgs.nixlore.dev>
References: <285037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285037#issuecomment-1935143589
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm on the struggle bus reviewing this due to
```
(bitbop) ubuntu@bitbop:~/nixpkgs$ NIX_PATH=.. nix-shell -p python3Packages.jax -p python3Packages.jaxlib-bin
these 6 derivations will be built:
  /nix/store/adk502vlk7wfzhxabzv87zn6m609hvyp-cudatoolkit-11.8.0.drv
  /nix/store/drnf81adqpqpnkvnx6xd7yq4x9nnhnx2-cudatoolkit-11.8.0-merged.drv
  /nix/store/qyf7lfwja0393a7j0svijw4kf7cxd0j4-bazel-build-jaxlib-0.4.23.drv
  /nix/store/fv485s8vijqqc0nri0c82ld9j59mhff8-python3.11-jaxlib-0.4.23.drv
  /nix/store/l7l4ixbq2wka45rf5rrfxhvzx42kg39x-python3.11-jaxlib-0.4.23.drv
  /nix/store/vqhd3adcfrhx3y16w0d05y1lakkf5m6v-python3.11-jax-0.4.23.drv
warning: Ignoring setting 'auto-allocate-uids' because experimental feature 'auto-allocate-uids' is not enabled
warning: Ignoring setting 'impure-env' because experimental feature 'configurable-impure-env' is not enabled
building '/nix/store/adk502vlk7wfzhxabzv87zn6m609hvyp-cudatoolkit-11.8.0.drv'...
Sourcing auto-add-opengl-runpath-hook
Using autoAddOpenGLRunpathPhase
Sourcing mark-for-cudatoolkit-root-hook
Running phase: qtPreHook
Running phase: unpackPhase
Creating directory pkg
/nix/store/pnjyl1yrlw63vypaypnp948gir430fk6-cuda_11.8.0_520.61.05_linux.run: line 226: /dev/tty: No such device or address
/nix/store/pnjyl1yrlw63vypaypnp948gir430fk6-cuda_11.8.0_520.61.05_linux.run: line 226: /dev/tty: No such device or address
Terminated
error: writing to file: No space left on device
```
But I have plenty of disk space... Seems like something is wrong with `cudaPackages_11_8.cudatoolkit`?
```
(bitbop) ubuntu@bitbop:~/nixpkgs$ NIX_PATH=.. nix-shell -p cudaPackages_11_8.cudatoolkit
this derivation will be built:
  /nix/store/adk502vlk7wfzhxabzv87zn6m609hvyp-cudatoolkit-11.8.0.drv
warning: Ignoring setting 'auto-allocate-uids' because experimental feature 'auto-allocate-uids' is not enabled
warning: Ignoring setting 'impure-env' because experimental feature 'configurable-impure-env' is not enabled
building '/nix/store/adk502vlk7wfzhxabzv87zn6m609hvyp-cudatoolkit-11.8.0.drv'...
Sourcing auto-add-opengl-runpath-hook
Using autoAddOpenGLRunpathPhase
Sourcing mark-for-cudatoolkit-root-hook
Running phase: qtPreHook
Running phase: unpackPhase
Creating directory pkg
/nix/store/pnjyl1yrlw63vypaypnp948gir430fk6-cuda_11.8.0_520.61.05_linux.run: line 226: /dev/tty: No such device or address
/nix/store/pnjyl1yrlw63vypaypnp948gir430fk6-cuda_11.8.0_520.61.05_linux.run: line 226: /dev/tty: No such device or address
Terminated
error: writing to file: No space left on device
```
