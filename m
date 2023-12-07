From: "mr360" <mr360@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] devcontainers-cli: init at 0.54.1
Date: Thu, 07 Dec 2023 06:14:54 +0000
Message-ID: <271392.rc1418433713@nixpkgs.nixlore.dev>
In-Reply-To: <271392.rc1414631834@nixpkgs.nixlore.dev>
References: <271392@nixpkgs.nixlore.dev> <271392.rc1414631834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271392#discussion_r1418433713
X-GitHub-Login: mr360
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/devcontainers-cli/default.nix b/pkgs/development/tools/devcontainers-cli/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  dontBuild = true;
> +  dontConfigure = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp -a "$src/." "$out"
> +    rm devcontainer.js

Correct, no point in having it the post step eliminates its usefulness.
