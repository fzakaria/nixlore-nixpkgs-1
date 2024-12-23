From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dnspy: init at 6.5.1
Date: Mon, 23 Dec 2024 23:08:18 +0000
Message-ID: <348390.rc1896191332@nixpkgs.nixlore.dev>
In-Reply-To: <348390.patch.19f8d48cad9c@nixpkgs.nixlore.dev>
References: <348390@nixpkgs.nixlore.dev> <348390.patch.19f8d48cad9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348390#discussion_r1896191332
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/combine-packages.nix b/pkgs/development/compilers/dotnet/combine-packages.nix
> @@ -32,14 +33,13 @@ mkWrapper "sdk" (buildEnv {
> [...]
>    ];
>    ignoreCollisions = true;
> -  nativeBuildInputs = [ makeWrapper ];
>    postBuild =
>      ''
>        mkdir -p "$out"/share/dotnet
> -      cp "${cli}"/share/dotnet/dotnet $out/share/dotnet
> +      cp "${cli}"/share/dotnet/${executableName} $out/share/dotnet

Shouldn't the target use `executableName` as well?
