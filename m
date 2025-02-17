From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trilinos: remove dangling symlink to fix build
Date: Mon, 17 Feb 2025 15:44:24 +0000
Message-ID: <382649.rc1958443658@nixpkgs.nixlore.dev>
In-Reply-To: <382649.rc1957442607@nixpkgs.nixlore.dev>
References: <382649@nixpkgs.nixlore.dev> <382649.rc1957442607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382649#discussion_r1958443658
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/trilinos/default.nix b/pkgs/development/libraries/science/math/trilinos/default.nix
> @@ -67,7 +67,7 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "trilinos";
>      repo = "Trilinos";
> -    rev = "${pname}-release-${lib.replaceStrings [ "." ] [ "-" ] version}";
> +    rev = "trilinos-release-${lib.replaceStrings [ "." ] [ "-" ] version}";

```suggestion
    tag = "trilinos-release-${lib.replaceStrings [ "." ] [ "-" ] version}";
```
