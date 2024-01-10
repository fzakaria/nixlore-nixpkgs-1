From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: apply runpath setup hooks to non-executable ELF files
Date: Wed, 10 Jan 2024 05:43:34 +0000
Message-ID: <277213.rc1446910283@nixpkgs.nixlore.dev>
In-Reply-To: <277213.rc1437325519@nixpkgs.nixlore.dev>
References: <277213@nixpkgs.nixlore.dev> <277213.rc1437325519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277213#discussion_r1446910283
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

Idk it's kind of neither here nor there: we're spawning subshells but we're nonetheless doing the bash loop instead of `-exec` because we want to invoke bash functions...  I'm fine with `find ... -exec`, and I put up with the `while ... done < <( ...)` loop for when the iteration body is pure bash (I hate the looks, but I pretend it's idiomatic and don't look). Am I a pessimist if I say we draw the worst from both worlds?
