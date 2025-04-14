From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] industrializer: unbreak on gcc 14, modernize
Date: Mon, 14 Apr 2025 03:01:19 +0000
Message-ID: <396082.rc2041337218@nixpkgs.nixlore.dev>
In-Reply-To: <396082.rc2041186638@nixpkgs.nixlore.dev>
References: <396082@nixpkgs.nixlore.dev> <396082.rc2041186638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396082#discussion_r2041337218
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/industrializer/package.nix b/pkgs/by-name/in/industrializer/package.nix
> @@ -42,6 +43,9 @@ stdenv.mkDerivation rec {
>  
>    preConfigure = "./autogen.sh";
>  
> +  # jack.c:190:5: error: initialization of 'const gchar * (*)(int)' {aka 'const char * (*)(int)'} from incompatible pointer type 'const char * (*)(int * (*)())

> Looks like a real incompatibility

This pointer incompatibility was always there, the only difference is now gcc is throwing an error about it. 

> it may need JACK enabled

jack and alsa are already in the build inputs.
