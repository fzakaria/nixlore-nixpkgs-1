From: "ilyist" <ilyist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonlight: 1.3.9 -> 1.3.14; moonlight: improved stuff and fixed updating
Date: Sun, 30 Mar 2025 02:08:22 +0000
Message-ID: <389945.rc2020047241@nixpkgs.nixlore.dev>
In-Reply-To: <389945.rc2017288770@nixpkgs.nixlore.dev>
References: <389945@nixpkgs.nixlore.dev> <389945.rc2017288770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389945#discussion_r2020047241
X-GitHub-Login: ilyist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonlight/package.nix b/pkgs/by-name/mo/moonlight/package.nix
> @@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> -  passthru.updateScript = nix-update-script { };
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };

1. It did not work last time I tested, but works now. Oh well, there is not much difference between `rev` and `tag` in this use case as far as I understand.
2. I am new to nixpkgs, thus confused me. Luckily I learned about `nix-shell maintainers/scripts/update.nix --argstr package <PACKAGE_NAME>`
