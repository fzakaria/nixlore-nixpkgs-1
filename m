From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_4: fix build issue introduced by texinfo 7.1 update
Date: Wed, 17 Jul 2024 16:28:15 +0000
Message-ID: <326249.rc1681352755@nixpkgs.nixlore.dev>
In-Reply-To: <326249.rc1681055181@nixpkgs.nixlore.dev>
References: <326249@nixpkgs.nixlore.dev> <326249.rc1681055181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326249#discussion_r1681352755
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

Yes, @alyssais, building the `ffmpeg` package worked and works fine with texinfo 7.1.

By "it", do you mean the Perl API, @Atemu ? If yes, at first glance it appears to be quite alive to me, see https://www.gnu.org/software/texinfo/manual/texi2any_api/texi2any_api.html
