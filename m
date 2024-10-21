From: "stianlagstad" <stianlagstad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextflow: When using docker and enabling tracing, processes fail within the docker containers due to paths to /nix/store/bash
Date: Mon, 21 Oct 2024 09:20:56 +0000
Message-ID: <350183.c2426100824@nixpkgs.nixlore.dev>
In-Reply-To: <350183@nixpkgs.nixlore.dev>
References: <350183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350183#issuecomment-2426100824
X-GitHub-Login: stianlagstad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a change which will add two more test cases, leading to failures:
```
nixos/tests/nextflow.nix --- Nix
23     run-nextflow-pipeline = pkgs.writeShellApplication {                    23     run-nextflow-pipeline = pkgs.writeShellApplication {
24       name = "run-nextflow-pipeline";                                       24       name = "run-nextflow-pipeline";
25       runtimeInputs = [ pkgs.nextflow ];                                    25       runtimeInputs = [ pkgs.nextflow ];
26       text = ''                                                             26       text = ''
27         export NXF_OFFLINE=true                                             27         export NXF_OFFLINE=true
28         for b in false true; do                                             28         for b in false true; do
29           echo "docker.enabled = $b" > nextflow.config                      29           for c in false true; do
..                                                                             30             echo "docker.enabled = $b" > nextflow.config
30           cat nextflow.config                                               31             echo "trace.enabled = $c" > nextflow.config
..                                                                             32             cat nextflow.config
31           nextflow run -ansi-log false ${hello}                             33             nextflow run -ansi-log false ${hello}
..                                                                             34           done
32         done                                                                35         done
33       '';                                                                   36       '';
34     };                                                                      37     };
35   in                                                                        38   in
36   {                                                                         39   {
```
