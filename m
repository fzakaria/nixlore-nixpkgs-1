From: "pseudocc" <pseudocc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] intel-npu-driver: init at 1.26.0
Date: Mon, 24 Mar 2025 02:47:18 +0000
Message-ID: <382756.rc2009384683@nixpkgs.nixlore.dev>
In-Reply-To: <382756.rc1978322430@nixpkgs.nixlore.dev>
References: <382756@nixpkgs.nixlore.dev> <382756.rc1978322430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382756#discussion_r2009384683
X-GitHub-Login: pseudocc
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

Why I am not copying this to a separate output is that, [user may just install the firmware without the driver](https://github.com/NixOS/nixpkgs/pull/382756#discussion_r1978326188), and this approach will not need the cmake env since the firmware binary is in the source tree.
