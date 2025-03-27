From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sierra-breeze-enhanced: 2.0.1 -> 2.1.0
Date: Thu, 27 Mar 2025 09:36:39 +0000
Message-ID: <385516.rc2016071570@nixpkgs.nixlore.dev>
In-Reply-To: <385516.patch.0ea643d90d89@nixpkgs.nixlore.dev>
References: <385516@nixpkgs.nixlore.dev> <385516.patch.0ea643d90d89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385516#discussion_r2016071570
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix b/pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix
> @@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "kupiqu";
>      repo = "SierraBreezeEnhanced";
> -    rev = "V${version}";
> +    rev = if version == "2.1.0" then "V.2.1.0" else "V${version}";

nit:
```suggestion
    tag = if version == "2.1.0" then "V.2.1.0" else "V${version}";
```
