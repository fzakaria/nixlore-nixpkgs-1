From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdiff3: mark as supported on darwin
Date: Wed, 27 Mar 2024 19:02:09 +0000
Message-ID: <299553.rc1541858281@nixpkgs.nixlore.dev>
In-Reply-To: <299553.patch.79b5c0054fb9@nixpkgs.nixlore.dev>
References: <299553@nixpkgs.nixlore.dev> <299553.patch.79b5c0054fb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299553#discussion_r1541858281
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/kdiff3/default.nix b/pkgs/tools/text/kdiff3/default.nix
> @@ -23,6 +23,11 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [ extra-cmake-modules kdoctools wrapQtAppsHook ];
>  
> +  postInstall = lib.optionalString stdenv.isDarwin ''
> +    cd $out
> +    ln -s Applications/KDE/kdiff3.app/Contents/MacOS bin

```suggestion
    ln -s $out/Applications/KDE/kdiff3.app/Contents/MacOS $out/bin
```

Or put a `()` so that `cd $out` runs in a subshell.
