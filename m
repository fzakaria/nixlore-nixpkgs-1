From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/manual: init chapter on fhs binaries
Date: Mon, 30 Oct 2023 21:42:29 +0000
Message-ID: <264433.rc1376832983@nixpkgs.nixlore.dev>
In-Reply-To: <264433.patch.48dbb2ae90be@nixpkgs.nixlore.dev>
References: <264433@nixpkgs.nixlore.dev> <264433.patch.48dbb2ae90be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264433#discussion_r1376832983
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/fhs.chapter.md b/nixos/doc/manual/configuration/fhs.chapter.md
> @@ -0,0 +1,199 @@
> [...]
> +$ nix-shell shell.nix
> +$ micromamba env create -n omnimotion python=3.8
> +$ eval "$(micromamba shell hook --shell=bash)"
> +$ micromamba activate omnimotion
> +$ micromamba install ...
> +$ pip install ...
> +```
> +

One notable limitation where nix-ld won't work, is however if you have try to use a library in a scripting language like python, where the interpreter comes from nixpkgs and hence NIX_LIBRARY_PATH is not effective: https://github.com/Mic92/nix-ld/tree/main#my-pythonnodejsrubyinterpreter-libraries-do-not-find-the-libraries-configured-by-nix-ld
