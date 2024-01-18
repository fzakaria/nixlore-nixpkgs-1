From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: generalize and refactor setup hooks
Date: Thu, 18 Jan 2024 14:20:31 +0000
Message-ID: <281576.rc1457510209@nixpkgs.nixlore.dev>
In-Reply-To: <281576.patch.63746cac08fe@nixpkgs.nixlore.dev>
References: <281576@nixpkgs.nixlore.dev> <281576.patch.63746cac08fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281576#discussion_r1457510209
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/auto-fix-elf-files.sh b/pkgs/development/cuda-modules/setup-hooks/auto-fix-elf-files.sh
> @@ -0,0 +1,62 @@
> [...]
> +  find "${outputPaths[@]}" -type f -print0  | while IFS= read -rd "" f; do
> +    if ! isELF "$f"; then
> +      continue
> +    elif elfHasDynamicSection "$f"; then
> +      # patchelf returns an error on statically linked ELF files, and in
> +      # practice fixing actions all involve patchelf
> +      echo "autoFixElfFiles: using $fixAction to fix $f"
> +      $fixAction "$f"

Do we allow splitting in `$fixAction` on purpose here?
