From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tamatool: fix darwin builds
Date: Wed, 06 Nov 2024 09:36:05 +0000
Message-ID: <353904.rc1830675164@nixpkgs.nixlore.dev>
In-Reply-To: <353904.rc1830538800@nixpkgs.nixlore.dev>
References: <353904@nixpkgs.nixlore.dev> <353904.rc1830538800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353904#discussion_r1830675164
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/tamatool/default.nix b/pkgs/applications/emulators/tamatool/default.nix
> @@ -56,6 +54,10 @@ stdenv.mkDerivation (finalAttrs: {
>      "CC=${stdenv.cc.targetPrefix}cc"
>    ];
>  
> +  env = {
> +    NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-framework CoreFoundation";
> +  };
> +

Updated
