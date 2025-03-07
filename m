From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superlu_dist: init at 9.1.0
Date: Fri, 07 Mar 2025 03:37:59 +0000
Message-ID: <386883.rc1984400236@nixpkgs.nixlore.dev>
In-Reply-To: <386883.patch.a44147316402@nixpkgs.nixlore.dev>
References: <386883@nixpkgs.nixlore.dev> <386883.patch.a44147316402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386883#discussion_r1984400236
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/superlu_dist/package.nix b/pkgs/by-name/su/superlu_dist/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +      parmetis
> +    ];
> +
> +  propagatedBuildInputs = [ blas ];
> +
> +  cmakeFlags =
> +    [
> +      (lib.cmakeBool "BUILD_SHARED_LIBS" true)

```suggestion
      (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
```
