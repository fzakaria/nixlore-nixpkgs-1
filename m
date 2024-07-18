From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_4: fix build issue introduced by texinfo 7.1 update
Date: Thu, 18 Jul 2024 17:15:08 +0000
Message-ID: <326249.rc1683221746@nixpkgs.nixlore.dev>
In-Reply-To: <326249.rc1681055181@nixpkgs.nixlore.dev>
References: <326249@nixpkgs.nixlore.dev> <326249.rc1681055181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326249#discussion_r1683221746
X-GitHub-Login: Atemu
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

Change the comment to

```suggestion
  # Texinfo version 7.1 introduced breaking changes, which older versions of ffmpeg do not handle.
```

because that's where it broke. From our perspective, it doesn't really matter when it was deprecated, just when it broke.
