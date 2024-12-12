From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu-vm: implement `virtualization.tpm.provisioning`
Date: Thu, 12 Dec 2024 12:37:00 +0000
Message-ID: <364379.rc1881986185@nixpkgs.nixlore.dev>
In-Reply-To: <364379.patch.b82554d2a42a@nixpkgs.nixlore.dev>
References: <364379@nixpkgs.nixlore.dev> <364379.patch.b82554d2a42a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364379#discussion_r1881986185
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -228,11 +228,38 @@ let
> [...]
> +          ]
> +        }:$PATH
> +
> +        tpm2_startup --clear
> +        tpm2_startup
> +
> +        ${lib.optionalString (cfg.tpm.provisioning != null)
> +          # Run provisinoning in a subshell not to pollute vars

```suggestion
          # Run provisioning in a subshell not to pollute vars
```
