From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: Fix rocm runtime issues
Date: Sun, 24 Mar 2024 05:14:15 +0000
Message-ID: <298077.rc1536739650@nixpkgs.nixlore.dev>
In-Reply-To: <298077.rc1536567409@nixpkgs.nixlore.dev>
References: <298077@nixpkgs.nixlore.dev> <298077.rc1536567409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298077#discussion_r1536739650
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ollama/default.nix b/pkgs/tools/misc/ollama/default.nix
> @@ -165,7 +165,8 @@ goBuild ((lib.optionalAttrs enableRocm {
>      # expose runtime libraries necessary to use the gpu
>      mv "$out/bin/ollama" "$out/bin/.ollama-unwrapped"
>      makeWrapper "$out/bin/.ollama-unwrapped" "$out/bin/ollama" \
> -      --suffix LD_LIBRARY_PATH : '/run/opengl-driver/lib:${lib.makeLibraryPath runtimeLibs}'
> +      --suffix LD_LIBRARY_PATH : '/run/opengl-driver/lib:${lib.makeLibraryPath runtimeLibs}' '' + lib.optionalString enableRocm ''\
> +      --set-default HIP_PATH ${pkgs.rocmPackages.meta.rocm-hip-libraries}

I think I tested this but without success. If you're not in a hurry I'll try it on Monday and merge if it works.
