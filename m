From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: apply runpath setup hooks to non-executable ELF files
Date: Thu, 28 Dec 2023 01:54:03 +0000
Message-ID: <277213.rc1437325519@nixpkgs.nixlore.dev>
In-Reply-To: <277213.patch.f5378ccb5dc5@nixpkgs.nixlore.dev>
References: <277213@nixpkgs.nixlore.dev> <277213.patch.f5378ccb5dc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277213#discussion_r1437325519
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

- [ ] Here the `|` pipe can be replaced with `< <( find ...)` just as used in the line above.

- [x] ~~Also, is `-d ""` actually correct? I saw people use `-d $'\0'` with `-print0` in other places. No idea how the syntax works but the intent is clear(er)~~
