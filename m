From: "hexchen" <hexchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackmagic-desktop-video,decklink: 12.5a15 -> 12.7.1a1
Date: Wed, 08 Nov 2023 15:40:28 +0000
Message-ID: <266285.rc1386825811@nixpkgs.nixlore.dev>
In-Reply-To: <266285.patch.32b10d49f6ec@nixpkgs.nixlore.dev>
References: <266285@nixpkgs.nixlore.dev> <266285.patch.32b10d49f6ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266285#discussion_r1386825811
X-GitHub-Login: hexchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/decklink/default.nix b/pkgs/os-specific/linux/decklink/default.nix
> @@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs =  kernel.moduleBuildDependencies;
>  
>    postUnpack = ''
> -    tar xf Blackmagic_Desktop_Video_Linux_${lib.versions.majorMinor version}/other/${stdenv.hostPlatform.uname.processor}/desktopvideo-${version}-${stdenv.hostPlatform.uname.processor}.tar.gz
> +    tar xf Blackmagic_Desktop_Video_Linux_${lib.versions.majorMinor version}.${lib.versions.patch version}/other/${stdenv.hostPlatform.uname.processor}/desktopvideo-${version}-${stdenv.hostPlatform.uname.processor}.tar.gz

I fear this will break again if we get a release without a patch...
