From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polyml,polyml{56,57}: fix build
Date: Fri, 17 Jan 2025 15:19:12 +0000
Message-ID: <372200.rc1920345827@nixpkgs.nixlore.dev>
In-Reply-To: <372200.patch.80a7b4106098@nixpkgs.nixlore.dev>
References: <372200@nixpkgs.nixlore.dev> <372200.patch.80a7b4106098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372200#discussion_r1920345827
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/polyml/5.6.nix b/pkgs/development/compilers/polyml/5.6.nix
> @@ -14,9 +14,17 @@ stdenv.mkDerivation {
> [...]
>    inherit version;
>  
> -  prePatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
> -    substituteInPlace configure.ac --replace stdc++ c++
> -  '';
> +  prePatch =
> +    lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      substituteInPlace configure.ac --replace stdc++ c++

```suggestion
      substituteInPlace configure.ac --replace-fail stdc++ c++
```
