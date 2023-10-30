From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/manual: init chapter on fhs binaries
Date: Mon, 30 Oct 2023 20:13:18 +0000
Message-ID: <264433.rc1376752212@nixpkgs.nixlore.dev>
In-Reply-To: <264433.patch.48dbb2ae90be@nixpkgs.nixlore.dev>
References: <264433@nixpkgs.nixlore.dev> <264433.patch.48dbb2ae90be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264433#discussion_r1376752212
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/fhs.chapter.md b/nixos/doc/manual/configuration/fhs.chapter.md
> @@ -0,0 +1,199 @@
> [...]
> +
> +```bash
> +$ nix-shell shell.nix
> +$ micromamba env create -n omnimotion python=3.8
> +$ eval "$(micromamba shell hook --shell=bash)"
> +$ micromamba activate omnimotion
> +$ micromamba install ...
> +$ pip install ...

This uses project-specific names and versions, which may not be appropriate? The original idea was to present an environment sufficient to run commands from the README of this repo: https://github.com/qianqianwang68/omnimotion. This would demonstrate how more complex projects that may depend on OpenGL and CUDA can be still handled with `nix-ld`. I am not sure if these explanations would make sense in the manual, but it's not good that I mention e.g. `libglvnd` and do not explain why?
