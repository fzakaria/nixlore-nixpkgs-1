From: "JeremiahSecrist" <JeremiahSecrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] serie: fixed rust check failures, added version test
Date: Sun, 04 Aug 2024 02:33:13 +0000
Message-ID: <332134.rc1702979240@nixpkgs.nixlore.dev>
In-Reply-To: <332134.rc1702977619@nixpkgs.nixlore.dev>
References: <332134@nixpkgs.nixlore.dev> <332134.rc1702977619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332134#discussion_r1702979240
X-GitHub-Login: JeremiahSecrist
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

so you're saying rely on the git on the system for runtime and only have this as a check? the program fails to run correctly if git is not installed.
