From: "pseudocc" <pseudocc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] intel-npu-driver: init at 1.26.0
Date: Tue, 04 Mar 2025 06:14:03 +0000
Message-ID: <382756.rc1978691689@nixpkgs.nixlore.dev>
In-Reply-To: <382756.rc1978322430@nixpkgs.nixlore.dev>
References: <382756@nixpkgs.nixlore.dev> <382756.rc1978322430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382756#discussion_r1978691689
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

I thought inheriting version and src will not cause building `intel-npu-driver`, let me re-organize this.
