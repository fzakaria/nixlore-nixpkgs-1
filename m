From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dnspy: init at 6.5.1
Date: Tue, 24 Dec 2024 00:37:59 +0000
Message-ID: <348390.rc1896234188@nixpkgs.nixlore.dev>
In-Reply-To: <348390.rc1896191332@nixpkgs.nixlore.dev>
References: <348390@nixpkgs.nixlore.dev> <348390.rc1896191332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348390#discussion_r1896234188
X-GitHub-Login: js6pak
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

It does, it copies `share/dotnet/dotnet[.exe]` into `share/dotnet` (a directory)
