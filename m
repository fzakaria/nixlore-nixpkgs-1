From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] rPackages.arrow: fix build v14.0.0.2
Date: Sat, 02 Mar 2024 20:52:04 +0000
Message-ID: <292149.rc1510062698@nixpkgs.nixlore.dev>
In-Reply-To: <292149.r1912741153@nixpkgs.nixlore.dev>
References: <292149@nixpkgs.nixlore.dev> <292149.r1912741153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292149#discussion_r1510062698
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -939,6 +938,27 @@ let
>    ];
>  
>    otherOverrides = old: new: {
> +    # arrow 14.0.0.2 on CRAN is lagging behind current libarrow release number
> +    # https://github.com/apache/arrow/issues/39698
> +    arrow = let
> +      arrow-cpp = pkgs.arrow-cpp.overrideAttrs (finalAttrs: previousAttrs: {
> +        version = "14.0.0";

```suggestion
      R-arrow-version = lib.versions.pad 3 (lib.strings.getVersion pkgs.rPackages.arrow);
      arrow-cpp = pkgs.arrow-cpp.overrideAttrs (finalAttrs: previousAttrs: {
        version = R-arrow-version;
```
