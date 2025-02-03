From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renpy: 8.3.1.24090601 -> 8.3.4.24120703; modernize derivation
Date: Mon, 03 Feb 2025 12:14:12 +0000
Message-ID: <378312.rc1939279144@nixpkgs.nixlore.dev>
In-Reply-To: <378312.rc1939237788@nixpkgs.nixlore.dev>
References: <378312@nixpkgs.nixlore.dev> <378312.rc1939237788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378312#discussion_r1939279144
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renpy/package.nix b/pkgs/by-name/re/renpy/package.nix
> @@ -97,21 +92,21 @@ stdenv.mkDerivation {
> [...]
>      nightly = False
>      # Look at https://renpy.org/latest.html for what to put.
>      version_name = '64bit Sensation'
>      EOF
>    '';
> 
> -  buildPhase = with python311.pkgs; ''
> +  buildPhase = with python.pkgs; ''

It does seems to not do anything anymore.
It built and ran with `with python.pkgs;` removed from both `buildPhase` and `installPhase` and a little in `env.NIX_CFLAGS_COMPILE`
Is this alright?
![image](https://github.com/user-attachments/assets/b6d93974-0341-4103-9b50-9391e88c7c02)
