From: "jl1990" <jl1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Katago not building with tensorrt backend
Date: Wed, 29 Jan 2025 23:38:18 +0000
Message-ID: <356824.c2623174578@nixpkgs.nixlore.dev>
In-Reply-To: <356824@nixpkgs.nixlore.dev>
References: <356824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356824#issuecomment-2623174578
X-GitHub-Login: jl1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you check this patch and determine if it works for you? I have only tested it on my computer and my normal configuration (which is TRT, but it interfaces with hardware, so there might be driver quirks.)
> 
> You can test it in the following way without missing around too much with your particular configuration if you use flakes. Just create a new folder, copy [package.nix](https://github.com/NixOS/nixpkgs/blob/7153dda83d068adbd492c72cd3dc4f0b8656b1ee/pkgs/by-name/ka/katago/package.nix) to this folder and rename it katago.nix, create a file named flake.nix with the following content:
> 
> ```
> {
>   inputs = {
>     flakeUtils.url = "github:numtide/flake-utils";
>     nixpkgs.url = "github:nixos/nixpkgs/nixos-24.11";
>   };
>   outputs = { self, ... } @ inputs:
>     inputs.flakeUtils.lib.eachSystem [ "x86_64-linux" ] (system:
>       let
>         pkgs = import inputs.nixpkgs {
>           inherit system;
>           config.allowUnfree = true;
>         };
>         katago = with pkgs; callPackage ./katago.nix {
>           backend = "tensorrt";
>           enableTrtPlanCache = true;
>           enableAVX2 = true;
>         };
> 
>       in rec {
>         devShells = {
>           default = with pkgs; mkShell {
>             nativeBuildInputs = [
>               katago
>             ];
>           };
>         };
> 
>         devShell = devShells.default;
>       }
>     );
> }
> ```
> 
> Finally, use `nix develop` to start a shell with katago installed, and then test the binary to make sure it works (you can use `katago testgpuerror -config my_config.cfg -model b28blahblah.bin.gz` as an easy functionality test.)

Thanks a lot!
 It seems to work, this was the result:

```
[jl1990@nixos:~/testKatago]$ katago testgpuerror -config /nix/store/l56sx43nddcrm7aqdqpzwmas6pdqhm51-katago-1.15.3/bin/default_gtp.cfg -model /nix/store/l56sx43nddcrm7aqdqpzwmas6pdqhm51-katago-1.15.3/bin/default_model.bin.gz
: Testing average errors between different GPU configurations...
: For batch test, using batch size from numSearchThreads in config: 32
: Initializing nneval using current config...
: nnRandSeed0 = 8486820806701347442
: After dedups: nnModelFile0 = /nix/store/l56sx43nddcrm7aqdqpzwmas6pdqhm51-katago-1.15.3/bin/default_model.bin.gz useFP16 auto useNHWC auto
: Initializing neural net buffer to be size 19 * 19 allowing smaller boards
: TensorRT backend thread 0: Found GPU NVIDIA GeForce RTX 2080 Ti memory 11536171008 compute capability major 7 minor 5
: TensorRT backend thread 0: Initializing (may take a long time)
: Creating new plan cache
: Saved new plan cache to /home/jl1990/.katago/trtcache/trt-100300_gpu-2a25d4df_net-kata1-b28c512nbt-s7915807488-d4517482653_5_max19x19_batch32_fp16
: TensorRT backend thread 0: Model version 15 useFP16 = true
: TensorRT backend thread 0: Model name: kata1-b28c512nbt-s7915807488-d4517482653
: Initializing nneval in fp32...
: nnRandSeed0 = 16140058068466977728
: After dedups: nnModelFile0 = /nix/store/l56sx43nddcrm7aqdqpzwmas6pdqhm51-katago-1.15.3/bin/default_model.bin.gz useFP16 auto useNHWC auto
: Initializing neural net buffer to be size 19 * 19 allowing smaller boards
: TensorRT backend thread 0: Found GPU NVIDIA GeForce RTX 2080 Ti memory 11536171008 compute capability major 7 minor 5
: TensorRT backend thread 0: Initializing (may take a long time)
: Creating new plan cache
: Saved new plan cache to /home/jl1990/.katago/trtcache/trt-100300_gpu-2a25d4df_net-kata1-b28c512nbt-s7915807488-d4517482653_5_max19x19_batch32_fp32
: TensorRT backend thread 0: Model version 15 useFP16 = false
: TensorRT backend thread 0: Model name: kata1-b28c512nbt-s7915807488-d4517482653
: Beginning evaluations! These may take a long time on pure CPU, or on a weak GPU, but on a decent GPU shouldn't take too long.
: Running evaluations in fp32
: Running batched evaluations in fp32
: Running evaluations using current config
: Running batched evaluations using current config
: Using unbatched fp32 as the reference values
: Computed stats on 2247 positions
: Reporting the average, 90%, 99%, and max abs error between the following configurations:
: fp32 error vs reference winrateError:                        0.00000%  0.00000%  0.00000%  0.00000%
: fp32 error vs reference leadError:                           0.00000   0.00000   0.00000   0.00000
: fp32 error vs reference scoreMeanError:                      0.00000   0.00000   0.00000   0.00000
: fp32 error vs reference scoreStdevError:                     0.00000   0.00000   0.00000   0.00000
: fp32 error vs reference topPolicyDelta:                      0.00000%  0.00000%  0.00000%  0.00000%
: fp32 error vs reference policyKLDiv:                         0.000000  0.000000  0.000000  0.000000
: fp32 error vs reference stWLErrorError:                      0.00000c  0.00000c  0.00000c  0.00000c
: fp32 error vs reference stScErrorError:                      0.00000   0.00000   0.00000   0.00000
: fp32 error vs reference ownershipError:                      0.00000c  0.00000c  0.00000c  0.00000c
: batched fp32 error vs reference winrateError:                0.00000%  0.00000%  0.00000%  0.00000%
: batched fp32 error vs reference leadError:                   0.00000   0.00000   0.00000   0.00000
: batched fp32 error vs reference scoreMeanError:              0.00000   0.00000   0.00000   0.00000
: batched fp32 error vs reference scoreStdevError:             0.00000   0.00000   0.00000   0.00000
: batched fp32 error vs reference topPolicyDelta:              0.00000%  0.00000%  0.00000%  0.00000%
: batched fp32 error vs reference policyKLDiv:                 0.000000  0.000000  0.000000  0.000000
: batched fp32 error vs reference stWLErrorError:              0.00000c  0.00000c  0.00000c  0.00000c
: batched fp32 error vs reference stScErrorError:              0.00000   0.00000   0.00000   0.00000
: batched fp32 error vs reference ownershipError:              0.00000c  0.00000c  0.00000c  0.00000c
: current cfg error vs reference winrateError:                 0.06411%  0.15888%  0.34492%  0.89707%
: current cfg error vs reference leadError:                    0.01404   0.02839   0.10441   0.37032
: current cfg error vs reference scoreMeanError:               0.01631   0.03249   0.11124   0.40388
: current cfg error vs reference scoreStdevError:              0.00601   0.01356   0.04072   0.12543
: current cfg error vs reference topPolicyDelta:               0.10354%  0.23949%  0.47051%  0.90013%
: current cfg error vs reference policyKLDiv:                  0.000023  0.000050  0.000110  0.000265
: current cfg error vs reference stWLErrorError:               0.02788c  0.06807c  0.21386c  0.69908c
: current cfg error vs reference stScErrorError:               0.00280   0.00643   0.02768   0.10370
: current cfg error vs reference ownershipError:               0.05290c  0.12498c  0.29739c  2.40614c
: batched current cfg error vs reference winrateError:         0.06411%  0.15888%  0.34492%  0.89707%
: batched current cfg error vs reference leadError:            0.01404   0.02839   0.10441   0.37032
: batched current cfg error vs reference scoreMeanError:       0.01631   0.03249   0.11124   0.40388
: batched current cfg error vs reference scoreStdevError:      0.00601   0.01356   0.04072   0.12543
: batched current cfg error vs reference topPolicyDelta:       0.10354%  0.23949%  0.47051%  0.90013%
: batched current cfg error vs reference policyKLDiv:          0.000023  0.000050  0.000110  0.000265
: batched current cfg error vs reference stWLErrorError:       0.02788c  0.06807c  0.21386c  0.69908c
: batched current cfg error vs reference stScErrorError:       0.00280   0.00643   0.02768   0.10370
: batched current cfg error vs reference ownershipError:       0.05290c  0.12498c  0.29739c  2.40614c
: GPU -1 finishing, processed 4494 rows 2389 batches
: GPU -1 finishing, processed 4494 rows 2389 batches
```
