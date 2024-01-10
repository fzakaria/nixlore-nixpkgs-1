From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: apply runpath setup hooks to non-executable ELF files
Date: Wed, 10 Jan 2024 11:36:29 +0000
Message-ID: <277213.rc1447259556@nixpkgs.nixlore.dev>
In-Reply-To: <277213.rc1437325519@nixpkgs.nixlore.dev>
References: <277213@nixpkgs.nixlore.dev> <277213.rc1437325519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277213#discussion_r1447259556
X-GitHub-Login: yannham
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

I don't know, it's probably a matter of taste :slightly_smiling_face: the OCamler in me finds reverse application (aka `|`) left-to-right composition order more readable.

Though I agree that a `find -exec` would do as well here, and I see your point that piping to a while loop makes it a bit less readable; pipe is probably better for short commands without control-flow.
