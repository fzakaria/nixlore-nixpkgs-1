From: "sixtysecrun" <sixtysecrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: Add xcodebuild to darwin build input.
Date: Sun, 29 Sep 2024 06:11:32 +0000
Message-ID: <340138.rc1779918342@nixpkgs.nixlore.dev>
In-Reply-To: <340138.rc1779908367@nixpkgs.nixlore.dev>
References: <340138@nixpkgs.nixlore.dev> <340138.rc1779908367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340138#discussion_r1779918342
X-GitHub-Login: sixtysecrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-cli/package.nix b/pkgs/by-name/bi/bitwarden-cli/package.nix
> @@ -34,6 +34,7 @@ buildNpmPackage rec {
>    ] ++ lib.optionals stdenv.isDarwin [
>      cctools
>      xcbuild.xcrun
> +    xcbuild.xcodebuild

@khaneliman With the suggested change there is an error:
```
error: undefined variable 'xcodebuild'
       at /home/runner/work/nixpkgs/nixpkgs/pkgs/by-name/bi/bitwarden-cli/package.nix:38:5:
           37|     xcbuild.xcrun
           38|     xcodebuild
             |     ^
           39|   ];
```
