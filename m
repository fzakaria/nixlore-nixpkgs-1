From: "1nv0k32" <1nv0k32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: add tpm2 device option
Date: Wed, 25 Jun 2025 09:20:59 +0000
Message-ID: <419703.rc2166245782@nixpkgs.nixlore.dev>
In-Reply-To: <419703.rc2166228654@nixpkgs.nixlore.dev>
References: <419703@nixpkgs.nixlore.dev> <419703.rc2166228654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419703#discussion_r2166245782
X-GitHub-Login: 1nv0k32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -821,6 +822,16 @@ in
>                    '';
>                  };
>  
> +                tpm2Device = mkOption {
> +                  default = "auto";

@SuperSandro2000 I was also thinking the same. But IMO, having `auto` would make it more generic, if TPM is available, it will discover and use it automatically, if not, it wouldn't cause any issues. I've just made it nullable, so user have the possibility to remove the option in case they are doing some abnormal stuff :D
