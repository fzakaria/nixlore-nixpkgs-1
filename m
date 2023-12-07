From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw: Fix MinGW Build
Date: Thu, 07 Dec 2023 19:11:54 +0000
Message-ID: <272684.rc1419491088@nixpkgs.nixlore.dev>
In-Reply-To: <272684.patch.3ffc6d1fc869@nixpkgs.nixlore.dev>
References: <272684@nixpkgs.nixlore.dev> <272684.patch.3ffc6d1fc869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272684#discussion_r1419491088
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glfw/3.x.nix b/pkgs/development/libraries/glfw/3.x.nix
> @@ -19,21 +19,22 @@ stdenv.mkDerivation rec {
>    # Fix linkage issues on X11 (https://github.com/NixOS/nixpkgs/issues/142583)
>    patches = lib.optional (!waylandSupport) ./x11.patch;
>  
> -  propagatedBuildInputs = [ (if stdenv.isDarwin then OpenGL else libGL) ];
> +  propagatedBuildInputs = [ ]
> +                          ++ lib.optionals stdenv.isDarwin [ OpenGL ]
> +                          ++ lib.optionals stdenv.isLinux [ libGL ];

```suggestion
  propagatedBuildInputs =
    lib.optionals stdenv.isDarwin [ OpenGL ]
    ++ lib.optionals stdenv.isLinux [ libGL ];
```
