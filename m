From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: 5.0 -> 5.5, cleanup/fix, add diniamo as a maintainer
Date: Mon, 02 Dec 2024 09:02:03 +0000
Message-ID: <357729.rc1865471065@nixpkgs.nixlore.dev>
In-Reply-To: <357729.patch.33dc8b231430@nixpkgs.nixlore.dev>
References: <357729@nixpkgs.nixlore.dev> <357729.patch.33dc8b231430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357729#discussion_r1865471065
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raylib/package.nix b/pkgs/by-name/ra/raylib/package.nix
> @@ -1,85 +1,80 @@
> [...]
> +      inherit pname;
> +      version = "5.5";
>  
> -  propagatedBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libGLU libX11 ]
> -    ++ lib.optionals stdenv.hostPlatform.isDarwin [ OpenGL ];
> +      src = fetchFromGitHub {
> +        owner = "raysan5";
> +        repo = pname;

- https://github.com/NixOS/nixpkgs/issues/277994
```suggestion
        repo = "raylib";
```
