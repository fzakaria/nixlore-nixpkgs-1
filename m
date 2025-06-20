From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blackmagic-desktop-video: 14.4.1 -> 15.0, add updateScript
Date: Fri, 20 Jun 2025 16:39:07 +0000
Message-ID: <418135.rc2159356470@nixpkgs.nixlore.dev>
In-Reply-To: <418135.rc2159317974@nixpkgs.nixlore.dev>
References: <418135@nixpkgs.nixlore.dev> <418135.rc2159317974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418135#discussion_r2159356470
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/decklink/default.nix b/pkgs/os-specific/linux/decklink/default.nix
> @@ -32,22 +32,24 @@ stdenv.mkDerivation (finalAttrs: {
>        arch = stdenv.hostPlatform.uname.processor;
>      in
>      ''
> -      tar xf Blackmagic_Desktop_Video_Linux_${lib.head (lib.splitString "a" finalAttrs.version)}/other/${arch}/desktopvideo-${finalAttrs.version}-${arch}.tar.gz
> -      moduleRoot=$NIX_BUILD_TOP/desktopvideo-${finalAttrs.version}-${stdenv.hostPlatform.uname.processor}/usr/src
> +      tar xf Blackmagic_Desktop_Video_Linux_${finalAttrs.version}/other/${arch}/desktopvideo-${finalAttrs.version}*-${arch}.tar.gz
> +      bmVersion=$(ls -d $NIX_BUILD_TOP/desktopvideo-${finalAttrs.version}*-${arch}/usr/src | sed -e 's/.*desktopvideo-\([[:digit:]\.a-z]\+\).*/\1/')

Yep, that's it. The version they use can have letters in it sometimes, e.g. for the current one "our" version is `14.4.1`, but "their" version is `14.4.1a4`, and the kernel modules use their version scheme in the directories.

But their API uses the normal version scheme, i.e. `14.4.1` without any additions, which is why we can't just use "their" version everywhere. It's very weird.
