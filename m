From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnat13: fix build on x86_64-darwin
Date: Sat, 06 Apr 2024 16:32:27 +0000
Message-ID: <300894.rc1554636993@nixpkgs.nixlore.dev>
In-Reply-To: <300894.rc1552309021@nixpkgs.nixlore.dev>
References: <300894@nixpkgs.nixlore.dev> <300894.rc1552309021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300894#discussion_r1554636993
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ada-modules/gprbuild/default.nix b/pkgs/development/ada-modules/gprbuild/default.nix
> @@ -41,6 +41,10 @@ stdenv.mkDerivation {
>      "LIBRARY_TYPE=relocatable"
>    ];
>  
> +  env = lib.optionalAttrs stdenv.isDarwin {
> +    NIX_LDFLAGS = "-headerpad_max_install_names";

#302144
