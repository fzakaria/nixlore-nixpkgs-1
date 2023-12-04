From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passmark-performancetest: init at 11.0.1002
Date: Mon, 04 Dec 2023 21:54:44 +0000
Message-ID: <261158.rc1414554063@nixpkgs.nixlore.dev>
In-Reply-To: <261158.rc1412840652@nixpkgs.nixlore.dev>
References: <261158@nixpkgs.nixlore.dev> <261158.rc1412840652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261158#discussion_r1414554063
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/passmark-performancetest/default.nix b/pkgs/tools/misc/passmark-performancetest/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    };
> +  };
> +in
> +stdenv.mkDerivation rec {
> +  inherit version;
> +  pname = "passmark-performancetest";
> +
> +  src = fetchurl (sources.${stdenv.system});

> I saw eval will only take place based on meta.platform

eval is for all platforms everything, meta.platform just limits what is being build afterwards.

> I use the same style as Geekbench

then it is doing the same mistake.

---

see https://github.com/NixOS/nixpkgs/blob/cc8f80e61865526340b36e7f092d00189649836c/nixos/modules/virtualisation/qemu-vm.nix#L912
