From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: apply runpath setup hooks to non-executable ELF files
Date: Thu, 28 Dec 2023 01:57:47 +0000
Message-ID: <277213.rc1437326703@nixpkgs.nixlore.dev>
In-Reply-To: <277213.rc1437325519@nixpkgs.nixlore.dev>
References: <277213@nixpkgs.nixlore.dev> <277213.rc1437325519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277213#discussion_r1437326703
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/auto-add-opengl-runpath-hook.sh b/pkgs/development/cuda-modules/setup-hooks/auto-add-opengl-runpath-hook.sh
> @@ -9,7 +9,7 @@ elfHasDynamicSection() {
>  autoAddOpenGLRunpathPhase() (
>    local outputPaths
>    mapfile -t outputPaths < <(for o in $(getAllOutputNames); do echo "${!o}"; done)
> -  find "${outputPaths[@]}" -type f -executable -print0  | while IFS= read -rd "" f; do
> +  find "${outputPaths[@]}" -type f -print0  | while IFS= read -rd "" f; do

- [ ] I also wonder if we should consider adding at least some `-iname`, just to have fewer reads on average? Like `-iname '*.so*' -or -iname '*.dylib*'`
