From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: fix passthru tests
Date: Fri, 29 Nov 2024 21:10:02 +0000
Message-ID: <354018.rc1863935944@nixpkgs.nixlore.dev>
In-Reply-To: <354018.patch.0462ffbc3070@nixpkgs.nixlore.dev>
References: <354018@nixpkgs.nixlore.dev> <354018.patch.0462ffbc3070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354018#discussion_r1863935944
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -140,15 +141,23 @@ buildDotnetModule (finalAttrs: {
> [...]
> -            touch $out
> -          '';
> +          runCommand "${pname}-test-${name}"
> +            {
> +              nativeBuildInputs = [ finalAttrs.finalPackage ];
> +              FONTCONFIG_FILE = makeFontsConf {
> +                fontDirectories = [ ];
> +              };

If we just want an empty and/or default fontconfig file, is there a better alternative to using `makeFontsConfig`?
