From: "xinyangli" <xinyangli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocis: init at 5.0.9
Date: Wed, 18 Sep 2024 02:31:44 +0000
Message-ID: <340706.c2357371545@nixpkgs.nixlore.dev>
In-Reply-To: <340706@nixpkgs.nixlore.dev>
References: <340706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340706#issuecomment-2357371545
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I'm not familiar with `pnpm.configHook`. It can be built on my side with nixpkgs-review:

log
```
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/cxdrr8233jxp46ffvdxkxk6pl934lswh-nixpkgs-review-2.10.5
copying path '/nix/store/cxdrr8233jxp46ffvdxkxk6pl934lswh-nixpkgs-review-2.10.5' from 'https://cache.nixos.org'...
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 35874, done.
remote: Counting objects: 100% (14878/14878), done.
remote: Compressing objects: 100% (438/438), done.
remote: Total 35874 (delta 14608), reused 14607 (delta 14428), pack-reused 20996 (from 1)
Receiving objects: 100% (35874/35874), 16.44 MiB | 5.77 MiB/s, done.
Resolving deltas: 100% (25470/25470), completed with 5217 local objects.
From https://github.com/NixOS/nixpkgs
   ca59219c43c5..a8d167c8905f  master     -> refs/nixpkgs-review/0
$ git worktree add /home/xin/.cache/nixpkgs-review/rev-3714e3d68e95093af4ad91748d66f9952d919a01/nixpkgs a8d167c8905fa42de212c274e4a043668cabb85f
Preparing worktree (detached HEAD a8d167c8905f)
Updating files: 100% (43269/43269), done.
HEAD is now at a8d167c8905f emacs30: init (#342408)
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/xin/.cache/nixpkgs-review/rev-3714e3d68e95093af4ad91748d66f9952d919a01/nixpkgs nixpkgs-overlays=/tmp/tmpz3kj7xc3 -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff 3714e3d68e95093af4ad91748d66f9952d919a01
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/xin/.cache/nixpkgs-review/rev-3714e3d68e95093af4ad91748d66f9952d919a01/nixpkgs nixpkgs-overlays=/tmp/tmpz3kj7xc3 -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
`[/n1 package added:
ocis-v5.0.7

warning: ignoring the client-specified setting 'system', because it is a restricted setting and you are not a trusted user
$ nix build --file /nix/store/cxdrr8233jxp46ffvdxkxk6pl934lswh-nixpkgs-review-2.10.5/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/xin/.cache/nixpkgs-review/rev-3714e3d68e95093af4ad91748d66f9952d919a01/nixpkgs nixpkgs-overlays=/tmp/tmpz3kj7xc3' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr system x86_64-linux --argstr nixpkgs-path /home/xin/.cache/nixpkgs-review/rev-3714e3d68e95093af4ad91748d66f9952d919a01/nixpkgs --argstr nixpkgs-config-path /tmp/tmp05i1vdmf.nix --argstr attrs-path /home/xin/.cache/nixpkgs-review/rev-3714e3d68e95093af4ad91748d66f9952d919a01/attrs.nix
warning: ignoring the client-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
1 package built:
ocis

$ /nix/store/i2lb92ljp62lzm30yk8n3g9mbdy1rr8s-nix-2.18.5/bin/nix-shell --argstr system x86_64-linux --argstr nixpkgs-path /home/xin/.cache/nixpkgs-review/rev-3714e3d68e95093af4ad91748d66f9952d919a01/nixpkgs --argstr nixpkgs-config-path /tmp/tmp05i1vdmf.nix --argstr attrs-path /home/xin/.cache/nixpkgs-review/rev-3714e3d68e95093af4ad91748d66f9952d919a01/attrs.nix --nix-path 'nixpkgs=/home/xin/.cache/nixpkgs-review/rev-3714e3d68e95093af4ad91748d66f9952d919a01/nixpkgs nixpkgs-overlays=/tmp/tmpz3kj7xc3' /nix/store/cxdrr8233jxp46ffvdxkxk6pl934lswh-nixpkgs-review-2.10.5/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix
these 3 paths will be fetched (1.70 MiB download, 10.90 MiB unpacked):
  /nix/store/qqz0gj9iaidabp7g34r2fb9mds6ahk8i-bash-interactive-5.2p32
  /nix/store/z7nr6aqlzv51pk5ar8bgzg2alfqvi8fd-ncurses-6.4.20221231
  /nix/store/xxcf5gwyn5pldv4b4wa2jw6vqg7v55y6-readline-8.2p10
copying path '/nix/store/z7nr6aqlzv51pk5ar8bgzg2alfqvi8fd-ncurses-6.4.20221231' from 'https://mirrors.cernet.edu.cn/nix-channels/store'...
copying path '/nix/store/xxcf5gwyn5pldv4b4wa2jw6vqg7v55y6-readline-8.2p10' from 'https://mirrors.cernet.edu.cn/nix-channels/store'...
copying path '/nix/store/qqz0gj9iaidabp7g34r2fb9mds6ahk8i-bash-interactive-5.2p32' from 'https://mirrors.cernet.edu.cn/nix-channels/store'...

[nix-shell:~/.cache/nixpkgs-review/rev-3714e3d68e95093af4ad91748d66f9952d919a01]$ sudo cat /etc/nix/nix.conf
# WARNING: this file is generated from the nix.* options in
# your NixOS configuration, typically
# /etc/nixos/configuration.nix.  Do not edit it!
allowed-users = *
auto-optimise-store = true
builders =
cores = 0
experimental-features = nix-command flakes
max-jobs = auto
require-sigs = true
sandbox = true
sandbox-fallback = false
secret-key-files = /etc/nix/key.private
substituters = https://nix-community.cachix.org https://cache.garnix.io https://cache.nixos.org/
system-features = nixos-test benchmark big-parallel kvm
trusted-public-keys = cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY= nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs= cache.garnix.io:CTFPyKSLcx5RMJKfLo5EEPUObbA78b0YQ2DTCJXqr9g= xin-1:8/ul1IhdWLswERF/8RfeAw8VZqjwHrJ1x55y1yjxQ+Y=
trusted-substituters =
trusted-users = root root
extra-allowed-users = nixseparatedebuginfod
extra-platforms = aarch64-linux i686-linux
extra-sandbox-paths = /run/binfmt /nix/store/jbaynbd1mpqpv79g8v0z56mslhnbmqcf-qemu-aarch64-binfmt-P-x86_64-unknown-linux-musl
extra-substituters = https://mirrors.cernet.edu.cn/nix-channels/store?priority=20
!include "/run/secrets/github_public_token"
```
show derivation
```json
xin@calcite ~/r/G/N/nixpkgs (ocis) [1]> nix derivation show /nix/store/k47v3cdxhngssfsi6881rlq6fcp7axhd-ocis-v5.0.7
{
  "/nix/store/gb563fmak41z7z6f41jc5rfcnfg1cl7d-ocis-v5.0.7.drv": {
    "args": [
      "-e",
      "/nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh"
    ],
    "builder": "/nix/store/izpf49b74i15pcr9708s3xdwyqs4jxwl-bash-5.2p32/bin/bash",
    "env": {
      "CGO_ENABLED": "1",
      "GO111MODULE": "on",
      "GOARCH": "amd64",
      "GOFLAGS": "-mod=vendor -trimpath",
      "GOOS": "linux",
      "GOTOOLCHAIN": "local",
      "__structuredAttrs": "",
      "buildInputs": "",
      "buildPhase": "runHook preBuild\ncp -r /nix/store/c848kp66xfgy9niy6mkvmaj9k538apr8-ocis-web-v8.0.5/share/* services/web/assets/\npnpm -C services/idp build\n\nmkdi
      "builder": "/nix/store/izpf49b74i15pcr9708s3xdwyqs4jxwl-bash-5.2p32/bin/bash",
      "checkPhase": "runHook preCheck\n# We do not set trimpath for tests, in case they reference test assets\nexport GOFLAGS=${GOFLAGS//-trimpath/}\n\nfor pkg in $(getG
      "cmakeFlags": "",
      "configureFlags": "",
      "configurePhase": "runHook preConfigure\n\nexport GOCACHE=$TMPDIR/go-cache\nexport GOPATH=\"$TMPDIR/go\"\nexport GOPROXY=off\nexport GOSUMDB=off\ncd \"$modRoot\"\n
      "deleteVendor": "",
      "depsBuildBuild": "",
      "depsBuildBuildPropagated": "",
      "depsBuildTarget": "",
      "depsBuildTargetPropagated": "",
      "depsHostHost": "",
      "depsHostHostPropagated": "",
      "depsTargetTarget": "",
      "depsTargetTargetPropagated": "",
      "disallowedReferences": "/nix/store/chzgk756zb2cqlzbjr86m0lfxi63cdfy-go-1.22.7",
      "doCheck": "1",
      "doInstallCheck": "",
      "enableParallelBuilding": "1",
      "enableParallelChecking": "1",
      "enableParallelInstalling": "1",
      "goModules": "",
      "installPhase": "mkdir -p $out/bin/\ncp ocis/bin/ocis $out/bin/\n",
      "ldflags": "-buildid=",
      "mesonFlags": "",
      "modRoot": "./",
      "name": "ocis-v5.0.7",
      "nativeBuildInputs": "/nix/store/chzgk756zb2cqlzbjr86m0lfxi63cdfy-go-1.22.7 /nix/store/09vbil20hj3gn9lb3djvbglyki9jr3i6-gnumake-4.4.1 /nix/store/w78sh036dyn14f29w8
      "out": "/nix/store/k47v3cdxhngssfsi6881rlq6fcp7axhd-ocis-v5.0.7",
      "outputs": "out",
      "patches": "",
      "pname": "ocis",
      "pnpmDeps": "/nix/store/c81c64ihp4w7ln32ajh8mhvqvx3k25pv-ocis-pnpm-deps",
      "pnpmRoot": "services/idp",
      "propagatedBuildInputs": "",
      "propagatedNativeBuildInputs": "",
      "proxyVendor": "",
      "src": "/nix/store/ccsmdfqdv3qfp7blm16k48j0h9jmpdw9-source",
      "stdenv": "/nix/store/91d27rjqlhkzx7mhzxrir1jcr40nyc7p-stdenv-linux",
      "strictDeps": "1",
      "system": "x86_64-linux",
      "version": "v5.0.7"
    },
    "inputDrvs": {
      "/nix/store/1j57pnsjj19kr5bq3jidlsbxa7hvv742-pnpm-config-hook.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/3hxn26fh3cpz4rnx3lcwm5cb0vg15rzk-nodejs-20.17.0.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/8i3bg094gazz9p50j8n79g1466s5z64f-source.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/a0i92bd09dhmgz85cbhm77wn8s0565l4-idp-assets-0-unstable-2020-10-14.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/chfhxyi3xfksz35is4x339cwls69jpc2-ocis-web-v8.0.5.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/gp0ma9f4n4nxmgbgl1g65kvlf05cl22y-go-1.22.7.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/j10bmk80vicjg0z0m6jglr8a9wyxzpv6-ocis-pnpm-deps.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/md9n6zgk7qnqv2ib4dnsy4rqnf91dqam-gnumake-4.4.1.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/s7hvxiy7934f539xy4df5mm6bsigvns0-bash-5.2p32.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/sbxnap725qcfsjgp21vjd1h6qpgi6gwj-stdenv-linux.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      }
    },
    "inputSrcs": [
      "/nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh"
    ],
    "name": "ocis-v5.0.7",
    "outputs": {
      "out": {
        "path": "/nix/store/k47v3cdxhngssfsi6881rlq6fcp7axhd-ocis-v5.0.7"
      }
    },
    "system": "x86_64-linux"
  }
}
```
With `nix build .#ocis`, I can get the same ocis-pnpm-deps derivation hash as you posted:

with nix build -L
```
xin@calcite ~/r/G/N/nixpkgs (ocis)> nix derivation show (readlink result)
{
  "/nix/store/06sa8q5h709dkzpg8s9hm5ihkgj5hriv-ocis-v5.0.7.drv": {
    "args": [
      "-e",
      "/nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh"
    ],
    "builder": "/nix/store/vpvy79k1qq02p1vyqjk6nb89gwhxqvyb-bash-5.2p32/bin/bash",
    "env": {
      "CGO_ENABLED": "1",
      "GO111MODULE": "on",
      "GOARCH": "amd64",
      "GOFLAGS": "-mod=vendor -trimpath",
      "GOOS": "linux",
      "GOTOOLCHAIN": "local",
      "__structuredAttrs": "",
      "buildInputs": "",
      "buildPhase": "runHook preBuild\npnpm -C services/idp build\nmake -C ocis VERSION=v5.0.7 DATE=v5.0.7 build\nrunHook postBuild\n",
      "builder": "/nix/store/vpvy79k1qq02p1vyqjk6nb89gwhxqvyb-bash-5.2p32/bin/bash",
      "checkPhase": "runHook preCheck\n# We do not set trimpath for tests, in case they reference test assets\nexport GOFLAGS=${GOFLAGS//-trimpath/}\n\nfor pkg in $(getGoDirs test); do\n  buildGoDir test \"$pkg\"\ndone\n\nrunHook postCheck\n",
      "cmakeFlags": "",
      "configureFlags": "",
      "configurePhase": "runHook preConfigure\n\nexport GOCACHE=$TMPDIR/go-cache\nexport GOPATH=\"$TMPDIR/go\"\nexport GOPROXY=off\nexport GOSUMDB=off\ncd \"$modRoot\"\n\n# currently pie is only enabled by default in pkgsMusl\n# this will respect the `hardening{Disable,Enable}` flags if set\nif [[ $NIX_HARDENING_ENABLE =~ \"pie\" ]]; then\n  export GOFLAGS=\"-buildmode=pie $GOFLAGS\"\nfi\n\nrunHook postConfigure\n",
      "deleteVendor": "",
      "depsBuildBuild": "",
      "depsBuildBuildPropagated": "",
      "depsBuildTarget": "",
      "depsBuildTargetPropagated": "",
      "depsHostHost": "",
      "depsHostHostPropagated": "",
      "depsTargetTarget": "",
      "depsTargetTargetPropagated": "",
      "disallowedReferences": "/nix/store/6rybf4g5b77kz27k07avr7qd44ssw3l2-go-1.22.6",
      "doCheck": "1",
      "doInstallCheck": "",
      "enableParallelBuilding": "1",
      "enableParallelChecking": "1",
      "enableParallelInstalling": "1",
      "goModules": "",
      "installPhase": "mkdir -p $out/bin/\ncp ocis/bin/ocis $out/bin/\n",
      "ldflags": "-buildid=",
      "mesonFlags": "",
      "modRoot": "./",
      "name": "ocis-v5.0.7",
      "nativeBuildInputs": "/nix/store/6rybf4g5b77kz27k07avr7qd44ssw3l2-go-1.22.6 /nix/store/i1ys5lhw9g9wcf6jz44n1m0k1p83zcr9-gnumake-4.4.1 /nix/store/alik5i1lm5kfm61fh3pg221czk7pmv4g-nodejs-20.16.0 /nix/store/aj5fdv6f04zwjrzkxqyl10dbr465qhy5-pnpm-config-hook",
      "out": "/nix/store/5lc0954hpr7m5pwaqhh5afas612wvzbf-ocis-v5.0.7",
      "outputs": "out",
      "patches": "",
      "pname": "ocis",
      "pnpmDeps": "/nix/store/c81c64ihp4w7ln32ajh8mhvqvx3k25pv-ocis-pnpm-deps",
      "pnpmRoot": "services/idp",
      "preConfigure": "cp -r /nix/store/4x31fbgsgzk00z67rpkx0p3jwzyqn928-ocis-web-v8.0.5/share/* services/web/assets/\nmkdir -p services/idp/assets/identifier/static\ncp -r /nix/store/l7hpn77ny4ckrv5wj3npzj80xdqp3h7b-idp-assets-0-unstable-2020-10-14/share/* services/idp/assets/identifier/static\n",
      "propagatedBuildInputs": "",
      "propagatedNativeBuildInputs": "",
      "proxyVendor": "",
      "src": "/nix/store/ccsmdfqdv3qfp7blm16k48j0h9jmpdw9-source",
      "stdenv": "/nix/store/ffr5qkpiyl0bdz15w1b8hmqnclw6938h-stdenv-linux",
      "strictDeps": "1",
      "system": "x86_64-linux",
      "version": "v5.0.7"
    },
    "inputDrvs": {
      "/nix/store/12p4myq9yrziavblqxnxn799kadbjalp-go-1.22.6.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/19jn6b1k1m1fr7m61aab13awd4qlyj7s-gnumake-4.4.1.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/6y6rf25m7a0lrw23d8834ig2cs79xvbn-ocis-web-v8.0.5.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/9c0dlcfdd852p3ra1zj640r8iq902hsm-pnpm-config-hook.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/aspgi912cdng87yfrgf9l9k0ir33fv37-idp-assets-0-unstable-2020-10-14.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/dc359zdj1bvhmgxyqq7s4i8vzf572fml-ocis-pnpm-deps.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/dn12i0sz5m4hix0lnn675kcs791dz3ja-stdenv-linux.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/lvnmaggm7nb8nndjps5lkmmcig0spdrr-bash-5.2p32.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/mfgxm2lx7akg6jilz52y2bzbzmb65dwi-source.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/qglnb6cq8h5pzmn5h0sxl4nq586lka1x-nodejs-20.16.0.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      }
    },
    "inputSrcs": [
      "/nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh"
    ],
    "name": "ocis-v5.0.7",
    "outputs": {
      "out": {
        "path": "/nix/store/5lc0954hpr7m5pwaqhh5afas612wvzbf-ocis-v5.0.7"
      }
    },
    "system": "x86_64-linux"
  }
}
```
But this derivation can be successfully built. I will try a clean rebuild after removing ocis-pnpm-deps from store.
