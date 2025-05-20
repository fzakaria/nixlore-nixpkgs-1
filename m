From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flashinfer: init at 0.2.5
Date: Tue, 20 May 2025 17:56:18 +0000
Message-ID: <408555.rc2098567101@nixpkgs.nixlore.dev>
In-Reply-To: <408555.patch.818b179bde1c@nixpkgs.nixlore.dev>
References: <408555@nixpkgs.nixlore.dev> <408555.patch.818b179bde1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408555#discussion_r2098567101
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flashinfer/default.nix b/pkgs/development/python-modules/flashinfer/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +  TORCH_CUDA_ARCH_LIST = "${lib.concatStringsSep ";" torch.cudaCapabilities}";
> +
> +  dependencies = [
> +    numpy
> +    torch
> +  ];
> +
> +  meta = with lib; {

You should also take `config` as an argument.

```suggestion
  meta = with lib; {
    broken = !torch.cudaSupport || !config.cudaSupport;
```
