From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_4: fix build issue introduced by texinfo 7.1 update
Date: Wed, 17 Jul 2024 14:56:37 +0000
Message-ID: <326249.rc1681209355@nixpkgs.nixlore.dev>
In-Reply-To: <326249.rc1681055181@nixpkgs.nixlore.dev>
References: <326249@nixpkgs.nixlore.dev> <326249.rc1681055181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326249#discussion_r1681209355
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -761,7 +761,9 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    strictDeps = true;
>  
> -  nativeBuildInputs = [ removeReferencesTo addDriverRunpath perl pkg-config texinfo yasm ]
> +  nativeBuildInputs = [ removeReferencesTo addDriverRunpath perl pkg-config yasm ]
> +  # Texinfo version 7 introduced breaking changes, which older versions of ffmpeg do not handle.

To my knowledge Texinfo version 7 already introduced breaking changes in their Perl API, what we are seeing here with Texinfo version 7.1 and `ffmpeg_4` specifically appears to be just a continuation of that.
If you see value in being more specific here, I'll happily amend the version, @alyssais 🙂
