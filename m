From: "xinyangli" <xinyangli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocis: init at 5.0.9
Date: Wed, 18 Sep 2024 03:10:19 +0000
Message-ID: <340706.c2357405490@nixpkgs.nixlore.dev>
In-Reply-To: <340706@nixpkgs.nixlore.dev>
References: <340706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340706#issuecomment-2357405490
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's strange. I can't reproduce even if I remove `ocis-pnpm-deps` and rebuild. Here is the `ocis-pnpm-deps` I got:

nix derivation show /nix/store/c81c64ihp4w7ln32ajh8mhvqvx3k25pv-ocis-pnpm-deps
```json
{
  "/nix/store/dc359zdj1bvhmgxyqq7s4i8vzf572fml-ocis-pnpm-deps.drv": {
    "args": [
      "-e",
      "/nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh"
    ],
    "builder": "/nix/store/vpvy79k1qq02p1vyqjk6nb89gwhxqvyb-bash-5.2p32/bin/bash",
    "env": {
      "__structuredAttrs": "",
      "buildInputs": "",
      "builder": "/nix/store/vpvy79k1qq02p1vyqjk6nb89gwhxqvyb-bash-5.2p32/bin/bash",
      "cmakeFlags": "",
      "configureFlags": "",
      "depsBuildBuild": "",
      "depsBuildBuildPropagated": "",
      "depsBuildTarget": "",
      "depsBuildTargetPropagated": "",
      "depsHostHost": "",
      "depsHostHostPropagated": "",
      "depsTargetTarget": "",
      "depsTargetTargetPropagated": "",
      "doCheck": "",
      "doInstallCheck": "",
      "dontBuild": "1",
      "dontConfigure": "1",
      "fixupPhase": "runHook preFixup\n\n# Remove timestamp and sort the json files\nrm -rf $out/v3/tmp\nfor f in $(find $out -name \"*.json\"); do\n  jq --sort-keys \"d
el(.. | .checkedAt?)\" $f | sponge $f\ndone\n\nrunHook postFixup\n",
      "installPhase": "runHook preInstall\n\nlockfileVersion=\"$(yq -r .lockfileVersion pnpm-lock.yaml)\"\nif [[ ${lockfileVersion:0:1} -gt 9 ]]; then\n  echo \"ERROR: l
ockfileVersion $lockfileVersion in pnpm-lock.yaml is too new for the provided pnpm version 9!\"\n  exit 1\nfi\n\nexport HOME=$(mktemp -d)\npnpm config set store-dir $out
\n# Some packages produce platform dependent outputs. We do not want to cache those in the global store\npnpm config set side-effects-cache false\n# As we pin pnpm versi
ons, we don't really care about updates\npnpm config set update-notifier false\n# Run any additional pnpm configuration commands that users provide.\n\n# pnpm is going t
o warn us about using --force\n# --force allows us to fetch all dependencies including ones that aren't meant for our host platform\npnpm install \\\n    --force \\\n
 --ignore-scripts \\\n     \\\n    --frozen-lockfile\n\nrunHook postInstall\n",
      "mesonFlags": "",
      "name": "ocis-pnpm-deps",
      "nativeBuildInputs": "/nix/store/q35mwzks79767rz6agab7919c6w22s4l-nss-cacert-3.101.1 /nix/store/rwypdgzzxk9740bd01irnq708p62axah-jq-1.7.1-dev /nix/store/sww15lfpa8
m7m05rcx6fig7visb94yyk-moreutils-0.69 /nix/store/1y9cr6yng82lkfk6yq7w60x45d726ffi-pnpm-9.7.0 /nix/store/ahch83vgag79gsiyvmqh6m1w6wwv9b9s-python3.12-yq-3.4.3",
      "out": "/nix/store/c81c64ihp4w7ln32ajh8mhvqvx3k25pv-ocis-pnpm-deps",
      "outputHash": "sha256-ojrgoyl+xBsgEsx3d3gv5Wf6ziabHoFkEpAoDZcYavo=",
      "outputHashMode": "recursive",
      "outputs": "out",
      "patches": "",
      "propagatedBuildInputs": "",
      "propagatedNativeBuildInputs": "",
      "sourceRoot": "source/services/idp",
      "src": "/nix/store/ccsmdfqdv3qfp7blm16k48j0h9jmpdw9-source",
      "stdenv": "/nix/store/ipjwd2g1kbfra83kd0dglx26xv7kn50n-stdenv-linux",
      "strictDeps": "",
      "system": "x86_64-linux",
      "version": "v5.0.7"
    },
    "inputDrvs": {
      "/nix/store/1yfcpc8qbg790k9jmcr7267ixijl11vq-pnpm-9.7.0.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/6sn8q8ssw50vvski2mifkyl8fqjjhbzs-stdenv-linux.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/7sayjrlawsxwan7pgd6ghxd4ibg3kwzv-python3.12-yq-3.4.3.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/bfl71xj1zs632dydnaf2cagsw4y5i2i2-moreutils-0.69.drv": {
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
      "/nix/store/ndrz7pvwjr31nirb2v16h1g5z8ngxvi5-nss-cacert-3.101.1.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/pnmywf05lvzrallwhyim293gv74pcykj-jq-1.7.1.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "dev"
        ]
      }
    },
    "inputSrcs": [
      "/nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh"
    ],
    "name": "ocis-pnpm-deps",
    "outputs": {
      "out": {
        "hash": "a23ae0a3297ec41b2012cc7777782fe567face269b1e81641290280d97186afa",
        "hashAlgo": "sha256",
        "method": "nar",
        "path": "/nix/store/c81c64ihp4w7ln32ajh8mhvqvx3k25pv-ocis-pnpm-deps"
      }
    },
    "system": "x86_64-linux"
  }
}
```
I guess it's a pnpm issue? I will try on another machine.
