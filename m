From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: darwin platform
Date: Sun, 12 Nov 2023 18:10:51 +0000
Message-ID: <266834.rc1390456959@nixpkgs.nixlore.dev>
In-Reply-To: <266834.patch.f7bfb80a2410@nixpkgs.nixlore.dev>
References: <266834@nixpkgs.nixlore.dev> <266834.patch.f7bfb80a2410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266834#discussion_r1390456959
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/reaper/default.nix b/pkgs/applications/audio/reaper/default.nix
> @@ -32,31 +35,50 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
> +  # default unpack complains about multiple directories
> +  unpackPhase = lib.optionalString stdenv.isDarwin ''
> +    runHook preUnpack
> +    undmg "$src"
> +    runHook postUnpack
> +  '';

What about setting `sourceRoot`?
