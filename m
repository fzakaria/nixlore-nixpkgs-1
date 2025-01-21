From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update umu-launcher: add attrs `extraLibraries` & `extraPkgs`
Date: Tue, 21 Jan 2025 17:15:50 +0000
Message-ID: <375423.rc1924105123@nixpkgs.nixlore.dev>
In-Reply-To: <375423.rc1923311237@nixpkgs.nixlore.dev>
References: <375423@nixpkgs.nixlore.dev> <375423.rc1923311237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375423#discussion_r1924105123
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umu-launcher/package.nix b/pkgs/by-name/um/umu-launcher/package.nix
> @@ -2,12 +2,15 @@
> [...]
>  }:
>  buildFHSEnv {
>    pname = "umu-launcher";
>    inherit (umu-launcher-unwrapped) version meta;
>  
> -  targetPkgs = pkgs: [ pkgs.umu-launcher-unwrapped ];
> +  targetPkgs = pkgs: [ pkgs.umu-launcher-unwrapped ] ++ extraPkgs pkgs;
> +  multiPkgs = pkgs: extraLibraries pkgs;

Answered my own question: https://github.com/NixOS/nixpkgs/pull/375423#issuecomment-2605310343

TL;DR: no, you can't use `overrideAttrs`.
