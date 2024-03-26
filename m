From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.torch: allow lazy loading libnvrtc
Date: Tue, 26 Mar 2024 15:15:31 +0000
Message-ID: <297590.rc1539464293@nixpkgs.nixlore.dev>
In-Reply-To: <297590.patch.a724abdad8a7@nixpkgs.nixlore.dev>
References: <297590@nixpkgs.nixlore.dev> <297590.patch.a724abdad8a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297590#discussion_r1539464293
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/auto-fix-elf-files.sh b/pkgs/development/cuda-modules/setup-hooks/auto-fix-elf-files.sh
> @@ -55,10 +62,51 @@ autoFixElfFiles() {
> [...]
> +
> +    echo "Executing elfAddRunpaths: ${elfAddRunpaths[@]}" >&2
> +    [[ -z "${elfPrependRunpaths[@]}" ]] || echo "elfPrependRunpaths: ${elfPrependRunpaths[@]}" >&2
> +
> +    declare elfAddRunpathsPrefix
> +    declare elfAddRunpathsSuffix
> +    elfBuildRunpathStrings
> +    autoFixElfFiles elfAddRunpathsAction

if `autoFixElfFiles` is only used there, I wonder if it's not simpler to inline it. As much as I liked my higher-order solution :stuck_out_tongue:  (or, another solution if we want to keep the code nicely modular in those different bash functions, would be to hardcode `elfAddRunpathsAction` instead of `fixAction`). Unless you envision `autoFixElfFiles` to be useful for other things?
