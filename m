From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: apply runpath setup hooks to non-executable ELF files
Date: Tue, 09 Jan 2024 13:22:26 +0000
Message-ID: <277213.rc1446083977@nixpkgs.nixlore.dev>
In-Reply-To: <277213.rc1437325519@nixpkgs.nixlore.dev>
References: <277213@nixpkgs.nixlore.dev> <277213.rc1437325519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277213#discussion_r1446083977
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

> Here the | pipe can be replaced with < <( find ...) just as used in the line above.

Funnily, we just had this discussion somewhere else with a colleague about `readarray`. I didn't get why Nixpkgs uses `readarray args < <(some_command)`, while to me, it's much more idiomatic to do `some_command | readarray args` (the pipe is more common, it's fewer characters, it doesn't involve a file redirection, etc.).

It turns out the version with `|` doesn't work because it runs each command in a separate subshell (at least in bash), and commands like `readarray` and `mapfile` use bash namerefs to fill the result (here note that `outputPaths` is passed as a bare symbol), but namerefs don't  propagate to parent shell. So, it turns out you can't use `|` with `mapfile` or `readarray` at all to set a variable declared before.

However, it seems it's not the case here. IMHO, the current version with `|` is simpler and more readable, and I don't see a good reason to imitate the `< <( cmd ...)` style.
