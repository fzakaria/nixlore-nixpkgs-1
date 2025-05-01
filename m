From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] asdf-vm: 0.15.0 -> 0.16.7
Date: Thu, 01 May 2025 18:56:09 +0000
Message-ID: <398980.rc2070659946@nixpkgs.nixlore.dev>
In-Reply-To: <398980.r2810463926@nixpkgs.nixlore.dev>
References: <398980@nixpkgs.nixlore.dev> <398980.r2810463926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398980#discussion_r2070659946
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asdf-vm/package.nix b/pkgs/by-name/as/asdf-vm/package.nix
> @@ -68,30 +68,31 @@ stdenv.mkDerivation rec {
> [...]
>      makeWrapper $out/share/asdf-vm/bin/asdf $out/bin/asdf \
>        --set ASDF_DIR $out/share/asdf-vm
>  
> -    installShellCompletion --cmd asdf \
> -      --zsh completions/_asdf \
> -      --fish completions/asdf.fish \
> -      --bash completions/asdf.bash
> +    runHook postInstall

The completions seems to be in `$out/share/asdf-vm/internal/completions/`, please make sure they're installed properly
