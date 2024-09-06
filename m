From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] dotnet: add override mechanism for nuget packages
Date: Fri, 06 Sep 2024 13:28:58 +0000
Message-ID: <339953.rc1747130345@nixpkgs.nixlore.dev>
In-Reply-To: <339953.patch.e6c700ed11f9@nixpkgs.nixlore.dev>
References: <339953@nixpkgs.nixlore.dev> <339953.patch.e6c700ed11f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339953#discussion_r1747130345
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-credential-manager/default.nix b/pkgs/applications/version-management/git-credential-manager/default.nix
> @@ -36,9 +32,8 @@ buildDotnetModule rec {
>    dotnetInstallFlags = [ "--framework" "net8.0" ];
>    executables = [ "git-credential-manager" ];
>  
> -  runtimeDeps = [ fontconfig ]
> -    ++ lib.optionals withGuiSupport [ libX11 libICE libSM ]

This was the only usage of `withGuiSupport`. I think it should be dropped from the argument list.
