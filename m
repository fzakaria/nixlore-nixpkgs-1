From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmitry: fix build on gcc 14
Date: Sun, 06 Apr 2025 19:07:59 +0000
Message-ID: <395854.rc2030234273@nixpkgs.nixlore.dev>
In-Reply-To: <395854.rc2030160509@nixpkgs.nixlore.dev>
References: <395854@nixpkgs.nixlore.dev> <395854.rc2030160509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395854#discussion_r2030234273
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmitry/package.nix b/pkgs/by-name/dm/dmitry/package.nix
> @@ -16,16 +17,24 @@ stdenv.mkDerivation {
> [...]
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "implicit-function-declaration.patch";
> +      url = "https://github.com/jaygreig86/dmitry/pull/14/commits/8385e1f915ba38938bca0453ed3302fa660aec07.patch";
> +      hash = "sha256-jkb6tFATGClFIShfEdQG95hn5+xlrhJ6JiGDwooEB4I=";
> +    })
> +  ];

> What is wrong with link?
> 
> > patches already merged upstream or published elsewhere should be retrieved using fetchpatch

> In the following cases, a .patch file should be added to Nixpkgs repository, instead of retrieved:
> - [...]
> - is already proposed upstream but not merged yet
