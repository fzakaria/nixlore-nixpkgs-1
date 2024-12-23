From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dnspy: init at 6.5.1
Date: Mon, 23 Dec 2024 23:09:09 +0000
Message-ID: <348390.rc1896191690@nixpkgs.nixlore.dev>
In-Reply-To: <348390.patch.19f8d48cad9c@nixpkgs.nixlore.dev>
References: <348390@nixpkgs.nixlore.dev> <348390.patch.19f8d48cad9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348390#discussion_r1896191690
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/combine-packages.nix b/pkgs/development/compilers/dotnet/combine-packages.nix
> @@ -14,6 +14,7 @@ dotnetPackages:
>  let
>    cli = builtins.head dotnetPackages;
>    mkWrapper = callPackage ./wrapper.nix { };
> +  executableName = "dotnet${stdenv.hostPlatform.extensions.executable}";

This should override `meta.mainProgram` or use `meta.mainProgram` and change it on the source of it.
