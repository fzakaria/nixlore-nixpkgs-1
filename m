From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cert-viewer: fix cross-compilation
Date: Sat, 27 Apr 2024 07:55:30 +0000
Message-ID: <307018.rc1581753967@nixpkgs.nixlore.dev>
In-Reply-To: <307018.patch.2066dc98960d@nixpkgs.nixlore.dev>
References: <307018@nixpkgs.nixlore.dev> <307018.patch.2066dc98960d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307018#discussion_r1581753967
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/cert-viewer/package.nix b/pkgs/by-name/ce/cert-viewer/package.nix
> @@ -21,10 +23,17 @@ buildGoModule rec {
> [...]
> -    installManPage cert-viewer.1
> -  '';
> +  postInstall =
> +    let
> +      prog =
> +        if stdenv.buildPlatform.canExecute stdenv.hostPlatform
> +        then "$out/bin/cert-viewer"
> +        else lib.getExe buildPackages.cert-viewer;

It can always be used?
