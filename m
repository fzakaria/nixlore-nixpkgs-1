From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flashinfer: init at 0.2.5
Date: Tue, 20 May 2025 21:43:28 +0000
Message-ID: <408555.c2895901764@nixpkgs.nixlore.dev>
In-Reply-To: <408555@nixpkgs.nixlore.dev>
References: <408555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408555#issuecomment-2895901764
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A note on building CUDA-enabled packages with Nixpkgs: CUDA support isn't enabled by default. In order to configure Nixpkgs to build packages with CUDA, make sure that you've got something like

Thanks - TIL!

I actually tested this package out in my package [here](https://github.com/nixvital/ml-pkgs/blob/main/flake.nix#L34), where I had 

```nix
_module.args.pkgs = import inputs.nixpkgs {
          inherit system;
          config = {
            allowUnfree = true;
            cudaSupport = true;
            cudaForwardCompat = true;
            # NOTE: This is mainly to rule out `sm_90a` from showing up in
            # `torch.cuda.get_arch_list`, which will trigger
            # https://github.com/pytorch/pytorch/issues/144037
            cudaCapabilities = [ "7.5" "8.6" "8.9" ];
          };
          .....
        };
``` 

I was not aware of `~/.config/nixpkgs/config.nix` as I am used to put it behind a flake where I had control on the `pkgs` instantiation.
