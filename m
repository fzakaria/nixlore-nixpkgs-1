From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] poco: add checkPhase
Date: Wed, 16 Jul 2025 17:58:21 +0000
Message-ID: <390150.c3079685878@nixpkgs.nixlore.dev>
In-Reply-To: <390150@nixpkgs.nixlore.dev>
References: <390150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390150#issuecomment-3079685878
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage I don't quite understand why so many packages fail to build for you. When I run the build locally, I only get build failures with ioq3-scion, which is quite finicky on Mac anyway (not sure it ever built, I tried to contribute patches but I haven't kept up to date with that package).

Looking at [what I think is the build log from your GitHub action](https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/16252612406/job/45884336732) I also don't understand why the other packages besides poco have failed there. My reeding of that log seems to suggest that nix didn't even try to build them?

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 390150`
Commit: `2a8e772fb192678b22c7afba4eb4851fa9a3d3a2`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- ioq3-scion

  :white_check_mark: 8 packages built:

- ioquake3
- mumble
- poco
- poco.dev
- quake3arena
- quake3arena-hires
- quake3demo
- quake3demo-hires

---

Error logs: `aarch64-darwin`

ioq3-scion
<pre>      _Netchan_InitSession in net_chan.o
  "_sodium_base642bin", referenced from:
      _Netchan_InitSession in net_chan.o
  "_sodium_bin2base64", referenced from:
      _CL_CheckForResend in cl_main.o
      _SV_Init in sv_init.o
  "_sodium_increment", referenced from:
      _Netchan_SendEncrypted in net_chan.o
  "_sodium_init", referenced from:
      _main in sys_main.o
  "_sodium_memzero", referenced from:
      _CL_ConnectionlessPacket in cl_main.o
ld: symbol(s) not found for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [Makefile:2447: build/release-darwin-arm64/ioquake3.arm64] Fehler 1
rm build/release-darwin-arm64/renderergl2/glsl/bokeh_fp.c build/release-darwin-arm64/renderergl2/glsl/calclevels4x_fp.c build/release-darwin-arm64/renderergl2/glsl/down4x_fp.c build/release-darwin-arm64/renderergl2/glsl/depthblur_fp.c build/release-darwin-arm64/renderergl2/glsl/dlight_fp.c build/release-darwin-arm64/renderergl2/glsl/dlight_vp.c build/release-darwin-arm64/renderergl2/glsl/down4x_vp.c build/release-darwin-arm64/renderergl2/glsl/bokeh_vp.c build/release-darwin-arm64/renderergl2/glsl/depthblur_vp.c build/release-darwin-arm64/renderergl2/glsl/calclevels4x_vp.c
make[2]: Verzeichnis „/nix/var/nix/builds/nix-build-ioq3-scion-unstable-2024-12-14.drv-0/source“ wird verlassen
make[1]: *** [Makefile:1639: targets] Fehler 2
make[1]: Verzeichnis „/nix/var/nix/builds/nix-build-ioq3-scion-unstable-2024-12-14.drv-0/source“ wird verlassen
make: *** [Makefile:1550: release] Fehler 2</pre>
