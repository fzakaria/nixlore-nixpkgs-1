From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonobus: 1.7.0 -> 1.7.2
Date: Thu, 21 Dec 2023 07:03:17 +0000
Message-ID: <274919.rc1433628424@nixpkgs.nixlore.dev>
In-Reply-To: <274919.patch.17156e1cf3dc@nixpkgs.nixlore.dev>
References: <274919@nixpkgs.nixlore.dev> <274919.patch.17156e1cf3dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274919#discussion_r1433628424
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

I've read discussion in previous MR, and I am still not sure why this is necessary, if it is, then maybe runtimeDependecies no longer necessary ?
