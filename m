From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.telepath: 0.3 -> 0.3.1
Date: Sun, 18 Feb 2024 10:15:28 +0000
Message-ID: <289714.rc1493727441@nixpkgs.nixlore.dev>
In-Reply-To: <289714.patch.a3f49e09c483@nixpkgs.nixlore.dev>
References: <289714@nixpkgs.nixlore.dev> <289714.patch.a3f49e09c483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289714#discussion_r1493727441
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/telepath/default.nix b/pkgs/development/python-modules/telepath/default.nix
> @@ -1,20 +1,18 @@
> [...]
>    format = "setuptools";
>  
> -  src = fetchFromGitHub {
> -    repo = "telepath";
> -    owner = "wagtail";
> -    rev = "v${version}";
> -    sha256 = "sha256-kfEAYCXbK0HTf1Gut/APkpw2krMa6C6mU/dJ0dsqzS0=";
> +  src = fetchPypi {

changing to fetchPypi is fine
but let's reiterate

the reason why fetching from github is preffered is because usually published packages don't contain all files, eg tests

if upstream fails to tag a release, maintainer can always just use raw rev

hopefully this can help you make the best choice on how to proceed
