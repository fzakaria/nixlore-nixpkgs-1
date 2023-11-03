From: "giomf" <giomf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] numbat: 1.6.3 -> 1.7.0
Date: Fri, 03 Nov 2023 23:02:59 +0000
Message-ID: <265345.rc1382276632@nixpkgs.nixlore.dev>
In-Reply-To: <265345.patch.5a39df91c1a6@nixpkgs.nixlore.dev>
References: <265345@nixpkgs.nixlore.dev> <265345.patch.5a39df91c1a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265345#discussion_r1382276632
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/numbat/package.nix b/pkgs/by-name/nu/numbat/package.nix
> @@ -1,27 +1,33 @@
> [...]
> -  cargoHash = "sha256-MPqJjCfIwgK8QigWQYfWAYlg9RNMzF4x+0SprS0raKY=";
> +  cargoHash = "sha256-skCvIMz50GqveyawVHicpEqMknvZuYNvp1u+gW4wG8A=";
>  
>    buildInputs = lib.optionals stdenv.isDarwin [
>      darwin.apple_sdk.frameworks.Security
>    ];
>  
> +  passthru.tests.version = testers.testVersion {

Is this how I works?
As I understand it, that should call "numbat --version" and check if the version number appears anywhere on stdout?
