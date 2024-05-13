From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: 2.0.0 -> 2.0.0-unstable-2024-09-29
Date: Mon, 13 May 2024 16:34:52 +0000
Message-ID: <283813.rc1598754956@nixpkgs.nixlore.dev>
In-Reply-To: <283813.patch.9ed5dad1e514@nixpkgs.nixlore.dev>
References: <283813@nixpkgs.nixlore.dev> <283813.patch.9ed5dad1e514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283813#discussion_r1598754956
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sioyek/default.nix b/pkgs/applications/misc/sioyek/default.nix
> @@ -65,30 +57,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  postInstall =
> +    if stdenv.isDarwin then ''
> +      cp -r pdf_viewer/shaders sioyek.app/Contents/MacOS/shaders
> +      cp pdf_viewer/prefs.config sioyek.app/Contents/MacOS/
> +      cp pdf_viewer/prefs_user.config sioyek.app/Contents/MacOS/
> +      cp pdf_viewer/keys.config sioyek.app/Contents/MacOS/
> +      cp pdf_viewer/keys_user.config sioyek.app/Contents/MacOS/
> +      cp tutorial.pdf sioyek.app/Contents/MacOS/

```suggestion
      cp pdf_viewer/{prefs,prefs_user,keys,key_user}.config tutorial.pdf sioyek.app/Contents/MacOS/
```
