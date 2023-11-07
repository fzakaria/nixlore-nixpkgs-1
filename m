From: "giomf" <giomf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numbat: Add modules folder
Date: Tue, 07 Nov 2023 09:01:32 +0000
Message-ID: <265744.rc1384584190@nixpkgs.nixlore.dev>
In-Reply-To: <265744.rc1384564936@nixpkgs.nixlore.dev>
References: <265744@nixpkgs.nixlore.dev> <265744.rc1384564936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265744#discussion_r1384584190
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/numbat/package.nix b/pkgs/by-name/nu/numbat/package.nix
> @@ -24,6 +24,13 @@ rustPlatform.buildRustPackage rec {
>      darwin.apple_sdk.frameworks.Security
>    ];
>  
> +  NUMBAT_SYSTEM_MODULE_PATH = "${placeholder "out"}/share/${pname}/modules";

I was unsure about this one. I found some packages in nixpkgs that use the "env." and others that dont.
Could you explain why?

The [documentation](https://nixos.org/manual/nix/stable/language/derivations.html) does say that `Every attribute is passed as an environment variable to the builder.`
