From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonobus: 1.7.0 -> 1.7.2
Date: Tue, 23 Jan 2024 11:30:19 +0000
Message-ID: <274919.rc1463133470@nixpkgs.nixlore.dev>
In-Reply-To: <274919.rc1433628424@nixpkgs.nixlore.dev>
References: <274919@nixpkgs.nixlore.dev> <274919.rc1433628424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274919#discussion_r1463133470
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonobus/default.nix b/pkgs/applications/audio/sonobus/default.nix
> @@ -56,6 +56,15 @@ stdenv.mkDerivation rec {
>      libXrandr
>    ];
>  
> +  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isLinux "-rpath ${lib.makeLibraryPath ([

sorry for late reply,  I just tried and without NIX_LDFLAGS -rpath  sonobus doesn't even start for me.

how about we make it use `finalAttrs.runtimeDependencies` ?
