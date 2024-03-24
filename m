From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: fix a symlink and use a smaller rocm path
Date: Sun, 24 Mar 2024 14:02:15 +0000
Message-ID: <298575.rc1536824026@nixpkgs.nixlore.dev>
In-Reply-To: <298575.rc1536771748@nixpkgs.nixlore.dev>
References: <298575@nixpkgs.nixlore.dev> <298575.rc1536771748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298575#discussion_r1536824026
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ollama/default.nix b/pkgs/tools/misc/ollama/default.nix
> @@ -68,6 +68,10 @@ let
>        cudaPackages.cudatoolkit
>        cudaPackages.cuda_cudart
>      ];
> +    postBuild = ''
> +      rm "$out/lib64"

It's a symlink, not a directory. I only do `rm` first instead of `ln -sf` because that complains of lack of permission. I don't see why using `rm -f` would be necessary? As far as I understand, `rm -f` simply suppresses errors and prompts, which shouldn't occur when removing a single symlink.

If the symlink is left alone, then it just points to another derivation's `lib64` symlink, which links to that wrong derivations `lib`. This replaces that incorrect symlink with one that points to the `lib` made with `buildEnv`. Though `lib64` probably isn't being used anyway, this could potentially prevent compilation errors.
