From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.torch: allow lazy loading libnvrtc
Date: Thu, 21 Mar 2024 12:07:25 +0000
Message-ID: <297590.rc1533776138@nixpkgs.nixlore.dev>
In-Reply-To: <297590.patch.a724abdad8a7@nixpkgs.nixlore.dev>
References: <297590@nixpkgs.nixlore.dev> <297590.patch.a724abdad8a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297590#discussion_r1533776138
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/auto-fix-elf-files.sh b/pkgs/development/cuda-modules/setup-hooks/auto-fix-elf-files.sh
> @@ -55,10 +62,51 @@ autoFixElfFiles() {
> [...]
> +# Expects that elfAddRunpathPrefix and elfAddRunpathSuffix are set
> +elfAddRunpathsAction() {
> +    local origPath="$(patchelf --print-rpath "$1")"
> +    local newPath
> +
> +    newPath="$elfAddRunpathsPrefix"
> +    newPath="${newPath}${newPath:+:}${origPath}"
> +    newPath="${newPath}${elfAddRunpathSuffix:+:}${elfAddRunpathSuffix}"

> I tried this against my setup using torch-bin and the issue persists; do the fixes in torch/default.nix need to be applied to bin.nix?

I didn't look at `torch-bin` although it's only natural it should be broken the same way.
I also noticed a typo in the setup-hook because of which the `libnvrtc` path got lost in `torch` too.


```suggestion
    newPath="${newPath}${elfAddRunpathsSuffix:+:}${elfAddRunpathsSuffix}"
````
