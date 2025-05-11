From: "David-Kopczynski" <David-Kopczynski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nav: 1.2.1 -> 1.3.1
Date: Sun, 11 May 2025 11:40:53 +0000
Message-ID: <405425.rc2083499084@nixpkgs.nixlore.dev>
In-Reply-To: <405425.rc2083303111@nixpkgs.nixlore.dev>
References: <405425@nixpkgs.nixlore.dev> <405425.rc2083303111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405425#discussion_r2083499084
X-GitHub-Login: David-Kopczynski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nav/package.nix b/pkgs/by-name/na/nav/package.nix
> @@ -40,7 +37,10 @@ stdenv.mkDerivation rec {
>      runHook postInstall
>    '';
>  
> -  passthru.updateScript = nix-update-script { };
> +  passthru.updateScript = writeScript "update" ''
> +    ${nix-update}/bin/nix-update nav --system x86_64-linux
> +    ${nix-update}/bin/nix-update nav --system aarch64-linux --version "skip"
> +  '';

I moved the script into its own file with appropriate shebangs. However, running `nix-shell maintainers/scripts/update.nix --argstr package nav` still seems to have some issues... not sure if this only works correctly in the pipeline or `--system` is broken with `nix-update`
