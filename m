From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.servant-auth-server: unbreak
Date: Fri, 22 Nov 2024 16:56:27 +0000
Message-ID: <358193.rc1854288256@nixpkgs.nixlore.dev>
In-Reply-To: <358193.patch.5e104797bad0@nixpkgs.nixlore.dev>
References: <358193@nixpkgs.nixlore.dev> <358193.patch.5e104797bad0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358193#discussion_r1854288256
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
> @@ -382,6 +382,9 @@ self: super: ({
>      '';
>    }) super.di-core;
>  
> +  # Requires /usr/bin/security which breaks sandbox
> +  servant-auth-server = dontCheck super.servant-auth-server;
> +

Morally this needs `__darwinAllowLocalNetworking = true;`, but since the tests only build outside of the sandbox anyway it has no effect.
