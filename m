From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu-vm: implement `virtualization.tpm.provisioning`
Date: Thu, 12 Dec 2024 03:58:20 +0000
Message-ID: <364379.rc1881347280@nixpkgs.nixlore.dev>
In-Reply-To: <364379.rc1881344555@nixpkgs.nixlore.dev>
References: <364379@nixpkgs.nixlore.dev> <364379.rc1881344555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364379#discussion_r1881347280
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -228,11 +228,37 @@ let
> [...]
> +        tpm2_startup --clear
> +        tpm2_startup
> +
> +        ${lib.optionalString (cfg.tpm.provisioning != null)
> +          # Run provisinoning in a subshell not to pollute vars
> +          ''
> +            (
> +                        export TCTI=swtpm:path="$NIX_SWTPM_DIR"/socket

If you were to use `tpm2-openssl`, then that would be `TPM2OPENSSL_TCTI`, everyone has its flavor. I thought providing a "generic" variable name was a good idea (that way you would re-export what you would need when you need it).

Otherwise I expect people to mostly use tpm2-tools.
