From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-cts: 1.3.7.0 -> 1.3.7.2
Date: Wed, 29 Nov 2023 16:02:45 +0000
Message-ID: <270906.rc1409513071@nixpkgs.nixlore.dev>
In-Reply-To: <270906.rc1409504341@nixpkgs.nixlore.dev>
References: <270906@nixpkgs.nixlore.dev> <270906.rc1409504341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270906#discussion_r1409513071
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/vulkan-cts/default.nix b/pkgs/tools/graphics/vulkan-cts/default.nix
> @@ -34,82 +37,86 @@ let
> [...]
> +      wrapProgram $out/bin/deqp-vk \
> +        --add-flags '--deqp-vk-library-path=${vulkan-loader}/lib/libvulkan.so' \
> +        --add-flags "--deqp-archive-dir=$out/archive-dir"
> +    '';
>  
> -  passthru.updateScript = ./update.sh;
> +    passthru.updateScript = ./update.sh;
> +    passthru.tests.run = runCommand "vulkan-cts-lavapipe-run" { nativeBuildInputs = [ pkg ]; } ''

Thanks! Didn’t know that
