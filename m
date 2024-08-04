From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] serie: fixed rust check failures, added version test
Date: Sun, 04 Aug 2024 02:35:57 +0000
Message-ID: <332134.rc1702981690@nixpkgs.nixlore.dev>
In-Reply-To: <332134.rc1702977619@nixpkgs.nixlore.dev>
References: <332134@nixpkgs.nixlore.dev> <332134.rc1702977619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332134#discussion_r1702981690
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serie/package.nix b/pkgs/by-name/se/serie/package.nix
> @@ -27,8 +30,9 @@ rustPlatform.buildRustPackage rec {
>      ]
>    );
>  
> -  # requires a git repository
> -  doCheck = false;
> +  nativeBuildInputs = [ gitMinimal ];

`nativeCheckInputs` and `nativeBuildInputs` are pretty much the same thing but `nativeCheckInputs` adds stuff for when you are doing checks instead of the whole build.
