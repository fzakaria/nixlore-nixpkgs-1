From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Sat, 13 Apr 2024 23:56:03 +0000
Message-ID: <288644.r1999383217@nixpkgs.nixlore.dev>
In-Reply-To: <288644@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#pullrequestreview-1999383217
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```nix
with import (builtins.getFlake github:errnoh/nixpkgs/add-zluda) { config.allowUnfree = true; };

let
  saxpy' = runCommand "saxpy-zluda" { nativeBuildInputs = [ makeWrapper ]; } ''
    mkdir "$out/bin" -p
    args=(
      makeWrapper
      ${lib.getExe cudaPackages.saxpy}
      "$out/bin/$name"
      --prefix LD_LIBRARY_PATH : "${lib.getLib zluda}/lib"
    )
    "''${args[@]}"
  '';
in

(singularity-tools.buildImage rec {
  name = "zluda";
  contents = [
    cudaPackages.saxpy
    saxpy'
  ];
  diskSize = 1024 * 64;
  memSize = diskSize;
}) // {
  passthru = { inherit saxpy'; };
}
```
```bash
❯ nom build -f zluda.nix
❯ rsync -LP zluda.sif lumi.csc.fi:proj-nixpkgs/
❯ ssh lumi.csc.fi srun --account=project_$lumi_project --partition=small-g --ntasks=1 --gpus-per-node=1 --time=00:05:00 singularity exec proj-nixpkgs/zluda.sif saxpy-zluda
srun: job 6896251 queued and waiting for resources
srun: job 6896251 has been allocated resources
WARNING: passwd file doesn't exist in container, not updating
WARNING: group file doesn't exist in container, not updating
Start
Runtime version: 12020
Driver version: 12020
Host memory initialized, copying to the device
Scheduled a cudaMemcpy, calling the kernel
Scheduled a kernel call
Max error: 0.000000
```

Reviewed-by: SomeoneSerge <SomeoneSerge@users.noreply.github.com>
