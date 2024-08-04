From: "JeremiahSecrist" <JeremiahSecrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] serie: fixed rust check failures, added version test
Date: Sun, 04 Aug 2024 02:47:44 +0000
Message-ID: <332134.rc1702988523@nixpkgs.nixlore.dev>
In-Reply-To: <332134.rc1702977619@nixpkgs.nixlore.dev>
References: <332134@nixpkgs.nixlore.dev> <332134.rc1702977619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332134#discussion_r1702988523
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

> Well, putting it in nativeBuildInputs still wouldn't fix for the runtime. Might have to wrap it or does it rely on the user already having git in $PATH? If so, still put it in nativeCheckInputs.

it relies on git being in the path, maybe I should add add it to the description ?
with that understood ill switch over to native check inputs
