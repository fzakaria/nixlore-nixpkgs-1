From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.typer: include optional dependencies
Date: Mon, 08 Jul 2024 01:31:47 +0000
Message-ID: <325223.rc1667841385@nixpkgs.nixlore.dev>
In-Reply-To: <325223.patch.3d126112328f@nixpkgs.nixlore.dev>
References: <325223@nixpkgs.nixlore.dev> <325223.patch.3d126112328f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325223#discussion_r1667841385
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typer/default.nix b/pkgs/development/python-modules/typer/default.nix
> @@ -33,11 +33,10 @@ buildPythonPackage rec {
>    propagatedBuildInputs = [
>      click
>      typing-extensions
> -  ];
> +  ] ++ optional-dependencies.standard;

Since optional-dependencies should not be included in dependencies, I think it's better to leave a comment explicitly.
