From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonobus: 1.7.0 -> 1.7.2
Date: Wed, 24 Jan 2024 03:33:16 +0000
Message-ID: <274919.rc1464256084@nixpkgs.nixlore.dev>
In-Reply-To: <274919.rc1433628424@nixpkgs.nixlore.dev>
References: <274919@nixpkgs.nixlore.dev> <274919.rc1433628424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274919#discussion_r1464256084
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonobus/default.nix b/pkgs/applications/audio/sonobus/default.nix
> @@ -56,6 +56,15 @@ stdenv.mkDerivation rec {
>      libXrandr
>    ];
>  
> +  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isLinux "-rpath ${lib.makeLibraryPath ([

Thanks for the suggestion. I've gone ahead and made the change. I think the reason why it works on my machine without `NIX_LDFLAGS` is that I have `programs.nix-ld.enable` set to true, so I'll have to remember that in the future.
