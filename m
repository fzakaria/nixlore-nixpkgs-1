From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: generalize and refactor setup hooks
Date: Thu, 18 Jan 2024 15:49:58 +0000
Message-ID: <281576.rc1457645371@nixpkgs.nixlore.dev>
In-Reply-To: <281576.rc1457503122@nixpkgs.nixlore.dev>
References: <281576@nixpkgs.nixlore.dev> <281576.rc1457503122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281576#discussion_r1457645371
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/auto-fix-elf-files.sh b/pkgs/development/cuda-modules/setup-hooks/auto-fix-elf-files.sh
> @@ -0,0 +1,62 @@
> [...]
> +echo "Sourcing cuda/fix-elf-files.sh"
> +
> +# Returns the exit code of patchelf --print-rpath.
> +# A return code of 0 (success) means the ELF file has a dynamic section, while
> +# a non-zero return code means the ELF file is statically linked (or is not an
> +# ELF file).
> +elfHasDynamicSection() {
> +  local libPath

What is the motivation for shifting, if we don't touch arguments anymore?
