From: "stianlagstad" <stianlagstad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nextflow: When using docker and enabling tracing, processes fail within the docker containers due to paths to /nix/store/bash
Date: Mon, 21 Oct 2024 08:24:55 +0000
Message-ID: <350183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350183
X-GitHub-Login: stianlagstad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm using `nextflow`, as packaged in https://github.com/NixOS/nixpkgs/pull/339197/, from the current unstable channel. This new packaging of nextflow has a patch to make sure the correct paths to bash is used depending on whether docker is enabled for the nextflow workflow run or not: https://github.com/NixOS/nixpkgs/blob/ccc0c2126893dd20963580b6478d1a10a4512185/pkgs/development/interpreters/nextflow/default.nix#L36-L45. I suspect that this patch does not do the correct thing if tracing is also enabled for the nextflow workflow run. When running with both docker and tracing enabled, I get this error:
```console
 N E X T F L O W   ~  version 24.08.0-edge

Launching `main.nf` [awesome_cori] DSL2 - revision: 5ad587431e

executor >  local (1)
[56/9687f5] sayHello (1) [100%] 1 of 1, failed: 1 ✘
ERROR ~ Error executing process > 'sayHello (1)'

Caused by:
  Process `sayHello (1)` terminated with an error exit status (127)
...

Command error:
  .command.run: line 154: /nix/store/717iy55ncqs0wmhdkwc5fg2vci5wbmq8-bash-5.2p32/bin/bash: No such file or directory

Work dir:
  /home/stian/devp/hello/work/56/9687f5d5b119c156ba9a46e4694428
...
```

The problem is in the `.command.run` file, where not all occurrences of paths to bash is handled correctly by the postPath. When I enable tracing in addition to docker, then the command in `.command.run` changes from this:
```bash
    docker run -i --cpu-shares 1024 -e "NXF_TASK_WORKDIR" -e "NXF_DEBUG=${NXF_DEBUG:=0}" -v /home/stian/devp/hello/work/56/9687f5d5b119c156ba9a46e4694428:/home/stian/devp/hello/work/56/9687f5d5b119c156ba9a46e4694428 -w "$NXF_TASK_WORKDIR" --name $NXF_BOXID quay.io/nextflow/bash /bin/bash /home/stian/devp/hello/work/56/9687f5d5b119c156ba9a46e4694428/.command.run
```
to this:
```bash
    docker run -i --cpu-shares 1024 -e "NXF_TASK_WORKDIR" -e "NXF_DEBUG=${NXF_DEBUG:=0}" -v /home/stian/devp/hello/work/56/9687f5d5b119c156ba9a46e4694428:/home/stian/devp/hello/work/56/9687f5d5b119c156ba9a46e4694428 -w "$NXF_TASK_WORKDIR" --name $NXF_BOXID quay.io/nextflow/bash /bin/bash /home/stian/devp/hello/work/56/9687f5d5b119c156ba9a46e4694428/.command.run nxf_trace
```
The addition of `nxf_trace` at the end there takes the bash script into the function `nxf_trace_linux` (or `nxf_trace_mac` is on mac), where there's a hardcoded path to the nix store-provided bash:
```bash
nxf_trace_linux() {
... 
    /nix/store/717iy55ncqs0wmhdkwc5fg2vci5wbmq8-bash-5.2p32/bin/bash -ue /home/stian/devp/hello/work/56/9687f5d5b119c156ba9a46e4694428/.command.sh &
...
```
This nix store-provided bash path should not be there as I enabled docker, but it remains, and causes the process to fail.

An additional occurrence of the nix store-provided bash path is present in the shebang of the `.command.sh` file, although it makes no difference to the result of the workflow run.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a shell with nextflow as packaged in https://github.com/NixOS/nixpkgs/pull/339197
2. Download the example workflow https://github.com/nextflow-io/hello, or use any other workflow and enable both docker and tracing.
3. Run the workflow and observe that you get an error similar to the above.

### Expected behavior
I expected the workflow run to succeed, and that the files `.command.run` and `.command.sh` should have no occurrences of paths to the nix store.

### Screenshots
NA

### Additional context
NA

### Notify maintainers
@edmundmiller @Etjean @rollf 

### Metadata
```console
[stian@stian-dell-nixos:~/devp/hello]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.56, NixOS, 24.05 (Uakari), 24.05.20241016.e001b23`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/apchqa88gf3yp1fghqn9aqkg0c2fm962-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350183
