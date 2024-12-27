From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_ssh_agent_auth: fix build with gcc14
Date: Fri, 27 Dec 2024 20:52:33 +0000
Message-ID: <368612.rc1898709817@nixpkgs.nixlore.dev>
In-Reply-To: <368612.rc1898697756@nixpkgs.nixlore.dev>
References: <368612@nixpkgs.nixlore.dev> <368612.rc1898697756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368612#discussion_r1898709817
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pam_ssh_agent_auth/package.nix b/pkgs/by-name/pa/pam_ssh_agent_auth/package.nix
> @@ -54,6 +54,11 @@ stdenv.mkDerivation rec {
>      "--with-cflags=-I$PWD"
>    ];
>  
> +  env.NIX_CFLAGS_COMPILE = toString [
> +    "-Wno-error=implicit-function-declaration"
> +    "-Wno-error=incompatible-pointer-types"
> +  ];

Thanks for the pointer. Do you know if these patch urls are stable enough to fetch them, or is it customary to copy them over?
