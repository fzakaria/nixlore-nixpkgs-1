From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: Fix rocm runtime issues
Date: Sun, 24 Mar 2024 07:01:03 +0000
Message-ID: <298077.rc1536753668@nixpkgs.nixlore.dev>
In-Reply-To: <298077.rc1536567409@nixpkgs.nixlore.dev>
References: <298077@nixpkgs.nixlore.dev> <298077.rc1536567409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298077#discussion_r1536753668
X-GitHub-Login: abysssol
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

This change worked right (used rocm) when I built it. It's not that important though, since your pr works correctly. I'm fine merging this sooner to get this fix into nixpkgs-unstable/nixos-unstable as soon as possible.
