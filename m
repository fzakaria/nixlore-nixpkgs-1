From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: generalize and refactor setup hooks
Date: Thu, 18 Jan 2024 14:16:45 +0000
Message-ID: <281576.rc1457504637@nixpkgs.nixlore.dev>
In-Reply-To: <281576.patch.63746cac08fe@nixpkgs.nixlore.dev>
References: <281576@nixpkgs.nixlore.dev> <281576.patch.63746cac08fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281576#discussion_r1457504637
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/auto-fix-elf-files.sh b/pkgs/development/cuda-modules/setup-hooks/auto-fix-elf-files.sh
> @@ -0,0 +1,62 @@
> [...]
> +
> +# Run a fix action on all dynamically linked ELF files in the outputs.
> +autoFixElfFiles() {
> +  local fixAction
> +  local outputPaths
> +
> +  if [[ $# -eq 0 ]]; then
> +    echo "autoFixElfFiles: no fix action provided"

`> &2` maybe
