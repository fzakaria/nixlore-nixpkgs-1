From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.img2pdf: fix evaluation on darwin
Date: Mon, 06 Nov 2023 01:01:23 +0000
Message-ID: <265752.rc1382692836@nixpkgs.nixlore.dev>
In-Reply-To: <265752.rc1382689278@nixpkgs.nixlore.dev>
References: <265752@nixpkgs.nixlore.dev> <265752.rc1382689278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265752#discussion_r1382692836
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/img2pdf/default.nix b/pkgs/development/python-modules/img2pdf/default.nix
> @@ -38,7 +44,7 @@ buildPythonPackage rec {
>    patches = [
>      (substituteAll {
>        src = ./default-icc-profile.patch;
> -      inherit colord;
> +      inherit srgbProfile;

Good suggestion, I've updated the commit.
