From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: init
Date: Sun, 20 Oct 2024 10:50:13 +0000
Message-ID: <342365.rc1807771409@nixpkgs.nixlore.dev>
In-Reply-To: <342365.patch.4c518a525d4d@nixpkgs.nixlore.dev>
References: <342365@nixpkgs.nixlore.dev> <342365.patch.4c518a525d4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342365#discussion_r1807771409
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
> @@ -0,0 +1,267 @@
> [...]
> +
> +    preBuild = ''
> +      premake5 gmake2
> +    '';
> +
> +    enableParallelBuilding = true;
> +    buildFlags = "verbose=true config=release ocgcore";
> +    makeFlags = "-C build";

```suggestion
    buildFlags = [
      "verbose=true"
      "config=release"
      "ocgcore"
    ];
    makeFlags = [
      "-C"
      "build"
    ];
```
