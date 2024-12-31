From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goocanvas2: fix gcc14 compilation
Date: Tue, 31 Dec 2024 09:40:55 +0000
Message-ID: <369348.rc1900016677@nixpkgs.nixlore.dev>
In-Reply-To: <369348.patch.cb31bc8b7954@nixpkgs.nixlore.dev>
References: <369348@nixpkgs.nixlore.dev> <369348.patch.cb31bc8b7954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369348#discussion_r1900016677
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/goocanvas/2.x.nix b/pkgs/development/libraries/goocanvas/2.x.nix
> @@ -41,6 +42,16 @@ stdenv.mkDerivation rec {
> [...]
> +  # add fedora patch to fix gcc-14 build
> +  # https://src.fedoraproject.org/rpms/goocanvas2/tree/main
> +  patches = [
> +    (fetchpatch rec {
> +      name = "goocanvas-2.0.4-Fix-building-with-GCC-14.patch";
> +      hash = "sha256-9uqqC1uKZF9TDz5dfDTKSRCmjEiuvqkLnZ9w6U+q2TI=";
> +      url = "https://src.fedoraproject.org/rpms/goocanvas2/raw/e799612a277262a0c6bd03db10a6ee9ca7871b9c/f/${name}";
> +    })

```suggestion
    (fetchpatch {
      name = "goocanvas-2.0.4-Fix-building-with-GCC-14.patch";
      url = "https://src.fedoraproject.org/rpms/goocanvas2/raw/e799612a277262a0c6bd03db10a6ee9ca7871b9c/f/goocanvas-2.0.4-Fix-building-with-GCC-14.patch";
      hash = "sha256-9uqqC1uKZF9TDz5dfDTKSRCmjEiuvqkLnZ9w6U+q2TI=";
    })
```

Using the full URL seems to be preferred (there're 2600+ `fetchpatch {` versus 5 `fetchpatch rec {` in the tree). LGTM otherwise.
