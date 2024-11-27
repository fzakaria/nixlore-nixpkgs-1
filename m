From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer: fix webkit2gtk
Date: Wed, 27 Nov 2024 11:14:43 +0000
Message-ID: <358948.rc1860475824@nixpkgs.nixlore.dev>
In-Reply-To: <358948.patch.047d14599900@nixpkgs.nixlore.dev>
References: <358948@nixpkgs.nixlore.dev> <358948.patch.047d14599900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358948#discussion_r1860475824
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
> @@ -15,6 +17,18 @@ bambu-studio.overrideAttrs (
>        hash = "sha256-h+cHWhrp894KEbb3ic2N4fNTn13WlOSYoMsaof0RvRI=";
>      };
>  
> +    nativeBuildInputs = (previousAttrs.nativeBuildInputs or [ ]) ++ [
> +      pkg-config
> +    ];
> +
> +    buildInputs = (previousAttrs.buildInputs or [ ]) ++ [

Let's remove webkitgtk_4_0 to reduce the build closure.


```suggestion
    buildInputs = (lib.remove webkitgtk_4_0 previousAttrs.buildInputs or [ ]) ++ [
```
