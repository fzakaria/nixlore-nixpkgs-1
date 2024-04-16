From: "hexchen" <hexchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackmagic-desktop-video,decklink: 12.5a15 -> 12.9a3
Date: Tue, 16 Apr 2024 21:10:27 +0000
Message-ID: <304621.rc1567945397@nixpkgs.nixlore.dev>
In-Reply-To: <304621.rc1567906657@nixpkgs.nixlore.dev>
References: <304621@nixpkgs.nixlore.dev> <304621.rc1567906657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304621#discussion_r1567945397
X-GitHub-Login: hexchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/blackmagic-desktop-video/default.nix b/pkgs/tools/video/blackmagic-desktop-video/default.nix
> @@ -73,7 +73,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    postUnpack = ''
> -    tar xf Blackmagic_Desktop_Video_Linux_${lib.versions.majorMinor version}/other/${stdenv.hostPlatform.uname.processor}/desktopvideo-${version}-${stdenv.hostPlatform.uname.processor}.tar.gz
> +    tar xf Blackmagic_Desktop_Video_Linux_${lib.head (lib.splitString "a" version)}/other/${stdenv.hostPlatform.uname.processor}/desktopvideo-${version}-${stdenv.hostPlatform.uname.processor}.tar.gz

the same tarball is needed for both the kernel module as well as the userspace tooling. the kernel module doesn't _technically_ require the userspace tooling (though in practice, it needs a proprietary binary to run since kernel module 11.5).

the duplicate code is ugly, i agree, and extracting it in a derivation would probably make sense. I don't know how exactly we'd want to structure that (since it's code shared between the kernel module and the userspace tools).

I'd want to fix that in a separate PR though. I'm planning to clean up this derivation a bit and package all the userland tools instead of just the bare minimum, that would probably the correct place to fix this code duplication as well.
