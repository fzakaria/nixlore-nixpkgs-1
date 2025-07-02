From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] intel-npu-driver: init at 1.26.0
Date: Wed, 02 Jul 2025 10:46:34 +0000
Message-ID: <382756.rc2179737307@nixpkgs.nixlore.dev>
In-Reply-To: <382756.rc1978322430@nixpkgs.nixlore.dev>
References: <382756@nixpkgs.nixlore.dev> <382756.rc1978322430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382756#discussion_r2179737307
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-npu-firmware/package.nix b/pkgs/by-name/in/intel-npu-firmware/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  ...
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  inherit (intel-npu-driver) version src;
> +  pname = "intel-npu-firmware";
> +
> +  installPhase = ''

Can we then set dontBuild to make that obvious?

I am not sure if that optimisation is worth it. Having two packages to update is some overhead and r-ryantm cannot deal with that properly, also when doing inherits.

Why not comine them again and move the firmware to the respecting output?
