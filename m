From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_ssh_agent_auth: fix build with gcc14
Date: Fri, 27 Dec 2024 20:11:41 +0000
Message-ID: <368612.rc1898697756@nixpkgs.nixlore.dev>
In-Reply-To: <368612.patch.777cd4573c77@nixpkgs.nixlore.dev>
References: <368612@nixpkgs.nixlore.dev> <368612.patch.777cd4573c77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368612#discussion_r1898697756
X-GitHub-Login: jchv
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

Hmm. At the very least, this could use a comment explaining it, and a link to the upstream issue.

Debian has also created a patch that fixes the specific code that causes the error, which is probably better than disabling the errors globally.

https://sources.debian.org/src/pam-ssh-agent-auth/0.10.3-11/debian/patches/1000-gcc-14.patch/

I won't personally try to block anyone on switching approaches but in either approach it would be good to link to the [upstream issue](https://github.com/jbeverly/pam_ssh_agent_auth/issues/47) so that it will be understood in the future.
