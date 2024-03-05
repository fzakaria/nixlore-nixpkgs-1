From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Initial RK3588 support in nixpkgs
Date: Tue, 05 Mar 2024 12:14:08 +0000
Message-ID: <292667.rc1512719964@nixpkgs.nixlore.dev>
In-Reply-To: <292667.rc1512636415@nixpkgs.nixlore.dev>
References: <292667@nixpkgs.nixlore.dev> <292667.rc1512636415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292667#discussion_r1512719964
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rk/rkbin/package.nix b/pkgs/by-name/rk/rkbin/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    mkdir $out
> +    mv bin doc $out/
> +  '';
> +
> +  ROCKCHIP_TPL_RK3588 = "bin/rk35/rk3588_ddr_lp4_2112MHz_lp5_2736MHz_v1.12.bin";

BL31 and ROCKCHIP_TPL are SoC [lineup] (i.e. same works for RK3588 **and** RK3588S) specific, not board specific
