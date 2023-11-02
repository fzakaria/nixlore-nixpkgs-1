From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fruit: init at 3.7.1
Date: Thu, 02 Nov 2023 02:54:17 +0000
Message-ID: <264642.rc1379534346@nixpkgs.nixlore.dev>
In-Reply-To: <264642.patch.fe0686de1b4b@nixpkgs.nixlore.dev>
References: <264642@nixpkgs.nixlore.dev> <264642.patch.fe0686de1b4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264642#discussion_r1379534346
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/fruit/package.nix b/pkgs/by-name/fr/fruit/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  nativeBuildInputs =
> +    [ cmake ]
> +    ++ lib.optional withBoost boost;
> +
> +  cmakeFlags = [ (lib.cmakeBool "FRUIT_USES_BOOST" withBoost) ];
> +  enableParallelBuilding = true;
> +  enableParallelInstalling = true;

```suggestion
```
Default to true.
