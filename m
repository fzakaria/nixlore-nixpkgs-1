From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] serie: fixed rust check failures, added version test
Date: Sun, 04 Aug 2024 02:44:22 +0000
Message-ID: <332134.rc1702985992@nixpkgs.nixlore.dev>
In-Reply-To: <332134.rc1702977619@nixpkgs.nixlore.dev>
References: <332134@nixpkgs.nixlore.dev> <332134.rc1702977619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332134#discussion_r1702985992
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

Well, putting it in `nativeBuildInputs` still wouldn't fix for the runtime. Might have to wrap it or does it rely on the user already having git in `$PATH`? If so, still put it in `nativeCheckInputs`.
