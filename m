From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: CUDA reformat with `nixfmt-rfc-style`
Date: Thu, 28 Mar 2024 08:43:09 +0000
Message-ID: <299578.rc1542522082@nixpkgs.nixlore.dev>
In-Reply-To: <299578@nixpkgs.nixlore.dev>
References: <299578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299578#discussion_r1542522082
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-cuda-formatted.yml b/.github/workflows/check-cuda-formatted.yml
> @@ -0,0 +1,36 @@
> [...]
> +            --pure \
> +            --packages nixfmt-rfc-style \
> +            --run \
> +              'nixfmt \
> +                --check \
> +                pkgs/development/cuda-modules \
> +                pkgs/test/cuda \
> +                pkgs/top-level/cuda-packages.nix'

In line with making the check more generic, I wonder if we should replace this with the list of files that changed between `HEAD` and the merge-base. This way we only "complain" about files brought into scope by PR authors
