From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dnspy: init at 6.5.1
Date: Tue, 24 Dec 2024 00:55:38 +0000
Message-ID: <348390.rc1896245637@nixpkgs.nixlore.dev>
In-Reply-To: <348390.rc1896192254@nixpkgs.nixlore.dev>
References: <348390@nixpkgs.nixlore.dev> <348390.rc1896192254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348390#discussion_r1896245637
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/add-nuget-deps/default.nix b/pkgs/build-support/dotnet/add-nuget-deps/default.nix
> @@ -4,12 +4,10 @@
> [...]
>    substituteAll,
> -  nuget-to-nix,
> -  nixfmt-rfc-style,
> -  nuget-to-json,
>    cacert,
>    fetchNupkg,
>    callPackage,
> +  buildPackages,

Packages for the build system platform as opposed to the host/target system.
It's where `nativeBuildInputs` gets the packages through splicing magic (which is why it's so confusing)
More info here https://nixos.org/manual/nixpkgs/unstable/#sec-cross-infra
