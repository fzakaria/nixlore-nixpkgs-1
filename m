From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openpgp-card-tools: Add shell completions and man pages
Date: Fri, 08 Nov 2024 19:49:11 +0000
Message-ID: <354287.rc1834990472@nixpkgs.nixlore.dev>
In-Reply-To: <354287.patch.5db8bf44deb0@nixpkgs.nixlore.dev>
References: <354287@nixpkgs.nixlore.dev> <354287.patch.5db8bf44deb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354287#discussion_r1834990472
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openpgp-card-tools/package.nix b/pkgs/by-name/op/openpgp-card-tools/package.nix
> @@ -37,6 +38,13 @@ rustPlatform.buildRustPackage rec {
>      };
>    };
>  
> +  postInstall = ''

Please make this conditional on `stdenv.buildPlatform.canExecute stdenv.hostPlatform`, otherwise it breaks cross compilation.
