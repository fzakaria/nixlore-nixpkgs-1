From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fix `release-cuda` eval errors
Date: Tue, 11 Feb 2025 12:15:31 +0000
Message-ID: <379768.c2650636594@nixpkgs.nixlore.dev>
In-Reply-To: <379768@nixpkgs.nixlore.dev>
References: <379768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379768#issuecomment-2650636594
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would I be correct in assuming that you've rebased this PR on top of [58edd1e (264446)](https://hydra.nix-community.org/eval/264446) before running it?

Yes.

I ran it again to get the errors:
```
in job ‘cudaPackages_12_3.cuda-samples.x86_64-linux’:
error:
       … while calling the 'deepSeq' builtin
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:479:35:
          478|     in
          479|     if drv == null then null else deepSeq drv' drv';
             |                                   ^
          480|

       … while evaluating the attribute 'outPath'
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:468:13:
          467|           value = commonAttrs // {
          468|             outPath = output.outPath;
             |             ^
          469|             drvPath = output.drvPath;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Failed to evaluate freeimage-unstable-2021-11-01: «insecure»: is marked as insecure

in job ‘cudaPackages_11_5.cuda-samples.x86_64-linux’:
error:
       … while calling the 'deepSeq' builtin
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:479:35:
          478|     in
          479|     if drv == null then null else deepSeq drv' drv';
             |                                   ^
          480|

       … while evaluating the attribute 'outPath'
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:468:13:
          467|           value = commonAttrs // {
          468|             outPath = output.outPath;
             |             ^
          469|             drvPath = output.drvPath;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Failed to evaluate freeimage-unstable-2021-11-01: «insecure»: is marked as insecure

in job ‘cudaPackages_12_2.cuda-samples.x86_64-linux’:
error:
       … while calling the 'deepSeq' builtin
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:479:35:
          478|     in
          479|     if drv == null then null else deepSeq drv' drv';
             |                                   ^
          480|

       … while evaluating the attribute 'outPath'
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:468:13:
          467|           value = commonAttrs // {
          468|             outPath = output.outPath;
             |             ^
          469|             drvPath = output.drvPath;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Failed to evaluate freeimage-unstable-2021-11-01: «insecure»: is marked as insecure

in job ‘truecrack-cuda.x86_64-linux’:
error:
       … while calling the 'deepSeq' builtin
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:479:35:
          478|     in
          479|     if drv == null then null else deepSeq drv' drv';
             |                                   ^
          480|

       … while evaluating the attribute 'outPath'
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:468:13:
          467|           value = commonAttrs // {
          468|             outPath = output.outPath;
             |             ^
          469|             drvPath = output.drvPath;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Failed to evaluate truecrack-3.6: «broken»: is marked as broken

in job ‘cudaPackages_11_8.cuda-samples.x86_64-linux’:
error:
       … while calling the 'deepSeq' builtin
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:479:35:
          478|     in
          479|     if drv == null then null else deepSeq drv' drv';
             |                                   ^
          480|

       … while evaluating the attribute 'outPath'
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:468:13:
          467|           value = commonAttrs // {
          468|             outPath = output.outPath;
             |             ^
          469|             drvPath = output.drvPath;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Failed to evaluate freeimage-unstable-2021-11-01: «insecure»: is marked as insecure

in job ‘python3Packages.bpycv.x86_64-linux’:
error:
       … while calling the 'deepSeq' builtin
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:479:35:
          478|     in
          479|     if drv == null then null else deepSeq drv' drv';
             |                                   ^
          480|

       … while evaluating the attribute 'outPath'
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:468:13:
          467|           value = commonAttrs // {
          468|             outPath = output.outPath;
             |             ^
          469|             drvPath = output.drvPath;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: fn-0.4.3 not supported for interpreter python3.12

in job ‘cudaPackages_11_0.cuda-samples.x86_64-linux’:
error:
       … while calling the 'deepSeq' builtin
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:479:35:
          478|     in
          479|     if drv == null then null else deepSeq drv' drv';
             |                                   ^
          480|

       … while evaluating the attribute 'outPath'
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:468:13:
          467|           value = commonAttrs // {
          468|             outPath = output.outPath;
             |             ^
          469|             drvPath = output.drvPath;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Failed to evaluate freeimage-unstable-2021-11-01: «insecure»: is marked as insecure

in job ‘cudaPackages_12_0.cuda-samples.x86_64-linux’:
error:
       … while calling the 'deepSeq' builtin
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:479:35:
          478|     in
          479|     if drv == null then null else deepSeq drv' drv';
             |                                   ^
          480|

       … while evaluating the attribute 'outPath'
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:468:13:
          467|           value = commonAttrs // {
          468|             outPath = output.outPath;
             |             ^
          469|             drvPath = output.drvPath;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Failed to evaluate freeimage-unstable-2021-11-01: «insecure»: is marked as insecure

in job ‘cudaPackages_11_1.cuda-samples.x86_64-linux’:
error:
       … while calling the 'deepSeq' builtin
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:479:35:
          478|     in
          479|     if drv == null then null else deepSeq drv' drv';
             |                                   ^
          480|

       … while evaluating the attribute 'outPath'
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:468:13:
          467|           value = commonAttrs // {
          468|             outPath = output.outPath;
             |             ^
          469|             drvPath = output.drvPath;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Failed to evaluate freeimage-unstable-2021-11-01: «insecure»: is marked as insecure

in job ‘colmap.x86_64-linux’:
error:
       … while calling the 'deepSeq' builtin
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:479:35:
          478|     in
          479|     if drv == null then null else deepSeq drv' drv';
             |                                   ^
          480|

       … while evaluating the attribute 'outPath'
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:468:13:
          467|           value = commonAttrs // {
          468|             outPath = output.outPath;
             |             ^
          469|             drvPath = output.drvPath;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Failed to evaluate freeimage-unstable-2021-11-01: «insecure»: is marked as insecure

in job ‘tts.x86_64-linux’:
error:
       … while calling the 'deepSeq' builtin
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:479:35:
          478|     in
          479|     if drv == null then null else deepSeq drv' drv';
             |                                   ^
          480|

       … while evaluating the attribute 'outPath'
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:468:13:
          467|           value = commonAttrs // {
          468|             outPath = output.outPath;
             |             ^
          469|             drvPath = output.drvPath;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Failed to evaluate python3.12-torch-2.5.1: «unfree»: has an unfree license (‘bsd3 issl unfreeRedistributable’)

in job ‘cudaPackages_11_6.cuda-samples.x86_64-linux’:
error:
       … while calling the 'deepSeq' builtin
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:479:35:
          478|     in
          479|     if drv == null then null else deepSeq drv' drv';
             |                                   ^
          480|

       … while evaluating the attribute 'outPath'
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:468:13:
          467|           value = commonAttrs // {
          468|             outPath = output.outPath;
             |             ^
          469|             drvPath = output.drvPath;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Failed to evaluate freeimage-unstable-2021-11-01: «insecure»: is marked as insecure

in job ‘cudaPackages_11_2.cuda-samples.x86_64-linux’:
error:
       … while calling the 'deepSeq' builtin
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:479:35:
          478|     in
          479|     if drv == null then null else deepSeq drv' drv';
             |                                   ^
          480|

       … while evaluating the attribute 'outPath'
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:468:13:
          467|           value = commonAttrs // {
          468|             outPath = output.outPath;
             |             ^
          469|             drvPath = output.drvPath;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Failed to evaluate freeimage-unstable-2021-11-01: «insecure»: is marked as insecure

in job ‘cudaPackages_11.cuda-samples.x86_64-linux’:
error:
       … while calling the 'deepSeq' builtin
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:479:35:
          478|     in
          479|     if drv == null then null else deepSeq drv' drv';
             |                                   ^
          480|

       … while evaluating the attribute 'outPath'
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:468:13:
          467|           value = commonAttrs // {
          468|             outPath = output.outPath;
             |             ^
          469|             drvPath = output.drvPath;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Failed to evaluate freeimage-unstable-2021-11-01: «insecure»: is marked as insecure

in job ‘cudaPackages_12_1.cuda-samples.x86_64-linux’:
error:
       … while calling the 'deepSeq' builtin
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:479:35:
          478|     in
          479|     if drv == null then null else deepSeq drv' drv';
             |                                   ^
          480|

       … while evaluating the attribute 'outPath'
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:468:13:
          467|           value = commonAttrs // {
          468|             outPath = output.outPath;
             |             ^
          469|             drvPath = output.drvPath;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Failed to evaluate freeimage-unstable-2021-11-01: «insecure»: is marked as insecure

in job ‘python3Packages.mxnet.x86_64-linux’:
error:
       … while calling the 'deepSeq' builtin
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:479:35:
          478|     in
          479|     if drv == null then null else deepSeq drv' drv';
             |                                   ^
          480|

       … while evaluating the attribute 'outPath'
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:468:13:
          467|           value = commonAttrs // {
          468|             outPath = output.outPath;
             |             ^
          469|             drvPath = output.drvPath;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Failed to evaluate mxnet-1.9.1: «broken»: is marked as broken

in job ‘cudaPackages_11_3.cuda-samples.x86_64-linux’:
error:
       … while calling the 'deepSeq' builtin
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:479:35:
          478|     in
          479|     if drv == null then null else deepSeq drv' drv';
             |                                   ^
          480|

       … while evaluating the attribute 'outPath'
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:468:13:
          467|           value = commonAttrs // {
          468|             outPath = output.outPath;
             |             ^
          469|             drvPath = output.drvPath;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Failed to evaluate freeimage-unstable-2021-11-01: «insecure»: is marked as insecure

in job ‘cudaPackages_11_4.cuda-samples.x86_64-linux’:
error:
       … while calling the 'deepSeq' builtin
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:479:35:
          478|     in
          479|     if drv == null then null else deepSeq drv' drv';
             |                                   ^
          480|

       … while evaluating the attribute 'outPath'
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:468:13:
          467|           value = commonAttrs // {
          468|             outPath = output.outPath;
             |             ^
          469|             drvPath = output.drvPath;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Failed to evaluate freeimage-unstable-2021-11-01: «insecure»: is marked as insecure

in job ‘pixinsight.x86_64-linux’:
error:
       … while calling the 'deepSeq' builtin
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:479:35:
          478|     in
          479|     if drv == null then null else deepSeq drv' drv';
             |                                   ^
          480|

       … while evaluating the attribute 'outPath'
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:468:13:
          467|           value = commonAttrs // {
          468|             outPath = output.outPath;
             |             ^
          469|             drvPath = output.drvPath;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Failed to evaluate pixinsight-1.8.9-3-20240625: «unfree»: has an unfree license (‘unfree’)

in job ‘python3Packages.pymc.x86_64-linux’:
error:
       … while calling the 'deepSeq' builtin
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:479:35:
          478|     in
          479|     if drv == null then null else deepSeq drv' drv';
             |                                   ^
          480|

       … while evaluating the attribute 'outPath'
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:468:13:
          467|           value = commonAttrs // {
          468|             outPath = output.outPath;
             |             ^
          469|             drvPath = output.drvPath;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Failed to evaluate python3.12-pytensor-2.26.4: «broken»: is marked as broken

in job ‘python3Packages.boxx.x86_64-linux’:
error:
       … while calling the 'deepSeq' builtin
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:479:35:
          478|     in
          479|     if drv == null then null else deepSeq drv' drv';
             |                                   ^
          480|

       … while evaluating the attribute 'outPath'
         at /nix/store/xqkfwfp7m4z00ir6464mj9x1nyrsm5zs-source/lib/customisation.nix:468:13:
          467|           value = commonAttrs // {
          468|             outPath = output.outPath;
             |             ^
          469|             drvPath = output.drvPath;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: fn-0.4.3 not supported for interpreter python3.12
```
