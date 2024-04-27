From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cert-viewer: fix cross-compilation
Date: Sat, 27 Apr 2024 12:48:07 +0000
Message-ID: <307018.rc1581825780@nixpkgs.nixlore.dev>
In-Reply-To: <307018.rc1581753967@nixpkgs.nixlore.dev>
References: <307018@nixpkgs.nixlore.dev> <307018.rc1581753967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307018#discussion_r1581825780
X-GitHub-Login: bjornfor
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

You mean buildPackages.cert-viewer? I did that at first, but then realised it creates infinite recursion.
