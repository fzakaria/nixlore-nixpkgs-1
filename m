From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] intel-npu-driver: init at 1.26.0
Date: Mon, 03 Mar 2025 22:18:06 +0000
Message-ID: <382756.rc1978322430@nixpkgs.nixlore.dev>
In-Reply-To: <382756.r2655481497@nixpkgs.nixlore.dev>
References: <382756@nixpkgs.nixlore.dev> <382756.r2655481497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382756#discussion_r1978322430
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

Why do we need to compile everything again? why not just copy it to a separate output?
