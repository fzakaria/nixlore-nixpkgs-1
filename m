From: "pete3n" <pete3n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kismet: fix cross compilation
Date: Fri, 22 Dec 2023 21:47:07 +0000
Message-ID: <276038.rc1435359274@nixpkgs.nixlore.dev>
In-Reply-To: <276038.rc1435168983@nixpkgs.nixlore.dev>
References: <276038@nixpkgs.nixlore.dev> <276038.rc1435168983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276038#discussion_r1435359274
X-GitHub-Login: pete3n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sniffers/kismet/default.nix b/pkgs/applications/networking/sniffers/kismet/default.nix
> @@ -39,6 +39,10 @@ stdenv.mkDerivation rec {
>        --replace "-m 4550" ""
>    '';
>  
> +  preConfigure = ''
> +    export PATH=${pkg-config}/bin/:$PATH

> This would not break native build, but still won't fix cross build. If it works for you, could be binfmt_misc interfering, please disable that and try again.

Aw, you are right. Good catch. I've been emulating pkg-config and the protoc compilers without realizing it :-|. This does not work without qemu-user-static package on Debian based machines or  boot.binfmt.emulatedSystems = [ "aarch64-linux" ] on NixOS. Still, this is the only way I have been able to semi-cross-compile on Non-NixOS machines. 

I guess if this isn't really suitable for a merge, I can create an issue, and then submit this gist: https://gist.github.com/pete3n/4d997ee43277d31e2d7ee2a987018f5f  as a solution to the issue? I just don't want other people to struggle the way I have to build this with pkgsCross.
