From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypress: lowercase symbolic link
Date: Sat, 14 Sep 2024 20:06:24 +0000
Message-ID: <341694.rc1759800869@nixpkgs.nixlore.dev>
In-Reply-To: <341694.patch.074fd2032c1a@nixpkgs.nixlore.dev>
References: <341694@nixpkgs.nixlore.dev> <341694.patch.074fd2032c1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341694#discussion_r1759800869
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/cypress/default.nix b/pkgs/development/web/cypress/default.nix
> @@ -67,11 +68,16 @@ in stdenv.mkDerivation rec {
> [...]
> -    ln -s $out/opt/cypress/Cypress $out/bin/Cypress
> -
> +    ln -s $out/opt/cypress/Cypress $out/bin/cypress
>      runHook postInstall
>    '';
>  
> +  postFixup = ''
> +    # exit with 1 after 25.05

IMO we should just drop it at that point and people will find the command not found
