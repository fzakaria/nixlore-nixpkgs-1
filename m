From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nav: 1.2.1 -> 1.3.1
Date: Sat, 10 May 2025 22:43:44 +0000
Message-ID: <405425.rc2083303111@nixpkgs.nixlore.dev>
In-Reply-To: <405425.patch.aa73a9761f39@nixpkgs.nixlore.dev>
References: <405425@nixpkgs.nixlore.dev> <405425.patch.aa73a9761f39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405425#discussion_r2083303111
X-GitHub-Login: pbsds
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

This may be missing a shebang, try with that and test the script again
