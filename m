From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Sat, 20 Jan 2024 00:59:45 +0000
Message-ID: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When creating a dev shell with `jaxlibWithCuda` + `jax`, the resulting environment cannot use CUDA with `jax`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a `flake.nix`

   ```nix
   {
     description = "Provide extra Nix packages for Machine Learning and Data Science";
     inputs = {
       nixpkgs.url = "github:NixOS/nixpkgs/nixos-23.11";

       utils.url = "github:numtide/flake-utils";
     };
     outputs = { self, nixpkgs, ... }@inputs: inputs.utils.lib.eachSystem [
       "x86_64-linux"
     ] (system:
       let pkgs = import nixpkgs {
             inherit system;
             config = {
               allowUnfree = true;
               cudaSupport = true;
               cudaCapabilities = [ "7.5" "8.6" ];
               cudaForwardCompat = false;
             };
           };
       in rec {
         devShells.default = pkgs.mkShell {
           name = "jax-dev";
           packages = [
             (pkgs.python3.withPackages (py-pkgs: with py-pkgs; [
               jax
               jaxlibWithCuda
             ]))
           ];
         };
       });
   }
   ```
   Note that I am using the `d2003f2223cbb8cd95134e4a0541beea215c1073` commit from nixos-23.11, which is the latest at this moment. However, I have tried the commit from a month ago and the problem was there as well.

2. Now, run `nix develop` with the above flake.
3. Run `python` and 

   ```console
   Python 3.11.6 (main, Oct  2 2023, 13:45:54) [GCC 12.3.0] on linux
   Type "help", "copyright", "credits" or "license" for more information.
   >>> import jax
   >>> jax.devices()
   An NVIDIA GPU may be present on this machine, but a CUDA-enabled jaxlib is not installed. Falling back to cpu.
   [CpuDevice(id=0)]
   ```
   Note that it reports `NVIDIA GPU` is found, but `jaxlib` does not seem to have CUDA enabled. 


The above `flake.nix` can be found [here](https://github.com/nixvital/ml-pkgs/blob/debug/jaxWithCuda/flake.nix).

### Expected behavior
It is expected that `jax` and `jaxlib` run with CUDA and GPU appears in the device list.

### Additional context

I am running this on my NixOS machine with a Nvidia GPU, where nvidia-driver is properly installed. I am also an intensive `pytorch` user and it works perfectly.

Also I vaguely remember such combination works correctly a few months ago.

### Notify maintainers

I am not particularly sure about the maintainers so I might be wrong. Based on `jax`'s commit history and meta I am goingt to @SomeoneSerge and @samuela 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.79, NixOS, 23.11 (Tapir), 23.11.20240105.c1be43e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282184
