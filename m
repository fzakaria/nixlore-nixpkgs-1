From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jotta-cli: 0.15.107955 -> 0.16.129390
Date: Sun, 09 Mar 2025 13:48:47 +0000
Message-ID: <388203.rc1986328476@nixpkgs.nixlore.dev>
In-Reply-To: <388203.patch.eb64988985b9@nixpkgs.nixlore.dev>
References: <388203@nixpkgs.nixlore.dev> <388203.patch.eb64988985b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388203#discussion_r1986328476
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/jotta-cli/package.nix b/pkgs/by-name/jo/jotta-cli/package.nix
> @@ -5,38 +5,35 @@
> [...]
> +    runHook preInstall
>  
> -  postFixup = ''
> -    patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) $out/bin/jotta-cli
> -    patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) $out/bin/jottad
> +    install -Dm0755 usr/bin/jotta-cli usr/bin/jottad -t $out/bin/
> +    mkdir -p $out/share/bash-completion/completions
>      $out/bin/jotta-cli completion bash > $out/share/bash-completion/completions/jotta-cli.bash

This should be conditional #308283
