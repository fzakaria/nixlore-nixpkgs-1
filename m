From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metals: use fixed-point mkDerivation
Date: Wed, 23 Apr 2025 19:25:31 +0000
Message-ID: <399829.rc2056751917@nixpkgs.nixlore.dev>
In-Reply-To: <399829.patch.5178484fffa5@nixpkgs.nixlore.dev>
References: <399829@nixpkgs.nixlore.dev> <399829.patch.5178484fffa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399829#discussion_r2056751917
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/metals/package.nix b/pkgs/by-name/me/metals/package.nix
> @@ -7,15 +7,15 @@
>    setJavaClassPath,
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```

and use `finalAttrs.deps` in line 33
