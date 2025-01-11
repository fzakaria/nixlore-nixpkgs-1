From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] onnxruntime: 1.18.1 -> 1.20.1; eigen: 3.4.0 -> 3.4.0-unstable-2022-05-19
Date: Sat, 11 Jan 2025 11:46:56 +0000
Message-ID: <364362.rc1911976396@nixpkgs.nixlore.dev>
In-Reply-To: <364362.patch.10c193946760@nixpkgs.nixlore.dev>
References: <364362@nixpkgs.nixlore.dev> <364362.patch.10c193946760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364362#discussion_r1911976396
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cudnn-frontend/default.nix b/pkgs/development/cuda-modules/cudnn-frontend/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +    moveToOutput "bin/legacy_samples" "$legacy_samples"
> +    moveToOutput "bin/samples" "$samples"
> +    moveToOutput "bin/tests" "$tests"
> +    if [[ -e "$out/bin" ]]
> +    then
> +      nixErrorLog "The bin directory in \$out should no longer exist."
> +      exit 1
> +    fi

What should be the contents of `$out`? It's not `bin/` and not python bindings. Cmake modules?
