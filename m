From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: add cuda-merged to buildInputs
Date: Sun, 15 Sep 2024 19:22:11 +0000
Message-ID: <342127.rc1760281842@nixpkgs.nixlore.dev>
In-Reply-To: <342127.rc1760276102@nixpkgs.nixlore.dev>
References: <342127@nixpkgs.nixlore.dev> <342127.rc1760276102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342127#discussion_r1760281842
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -141,6 +141,7 @@ goBuild (
>      buildInputs =
>        lib.optionals enableRocm (rocmLibs ++ [ libdrm ])
>        ++ lib.optionals enableCuda [
> +        cudaToolkit

Also note that this `cudaToolkit` is local to this file and does not come from elsewhere in nixpkgs, https://github.com/NixOS/nixpkgs/blob/996b43788bc3dfb0a772a0d666701b81dfce646b/pkgs/by-name/ol/ollama/package.nix#L82-L90
