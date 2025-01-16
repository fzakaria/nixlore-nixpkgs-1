From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursor -> add platforms
Date: Thu, 16 Jan 2025 02:32:44 +0000
Message-ID: <373494.rc1917581016@nixpkgs.nixlore.dev>
In-Reply-To: <373494.patch.794bcfa10244@nixpkgs.nixlore.dev>
References: <373494@nixpkgs.nixlore.dev> <373494.patch.794bcfa10244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373494#discussion_r1917581016
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -54,15 +66,32 @@ let
> [...]
> -  src = wrappedAppImage;
> +  inherit src;
>  
> -  nativeBuildInputs = [ makeWrapper ];
> +  nativeBuildInputs = [ makeWrapper ] ++ lib.optionals stdenvNoCC.isDarwin [ undmg ];
>  
> -  installPhase = appimageInstall;
> +  unpackPhase = if stdenvNoCC.isDarwin then darwinUnpackPhase else null;

Likewise, this goes away since `undmg` in the build phase will do it for us.
```suggestion
```
