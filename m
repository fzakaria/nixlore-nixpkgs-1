From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF: add cloudHypervisorSupport
Date: Mon, 15 Apr 2024 14:15:29 +0000
Message-ID: <297475.rc1565873493@nixpkgs.nixlore.dev>
In-Reply-To: <297475.rc1565865827@nixpkgs.nixlore.dev>
References: <297475@nixpkgs.nixlore.dev> <297475.rc1565865827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297475#discussion_r1565873493
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
> @@ -24,41 +24,36 @@
> [...]
>  # doing.
>  , sourceDebug ? false
> +, projectDscPath ? {
> +    i686 = "OvmfPkg/OvmfPkgIa32.dsc";
> +    x86_64 = "OvmfPkg/OvmfPkgX64.dsc";
> +    aarch64 = "ArmVirtPkg/ArmVirtQemu.dsc";
> +    riscv64 = "OvmfPkg/RiscVVirt/RiscVVirtQemu.dsc";
> +  }.${stdenv.hostPlatform.parsed.cpu.name}

Please also mention that this is in OVMF so that end users will know where this throw comes from.
