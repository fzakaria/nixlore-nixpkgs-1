From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pulumi: fix build
Date: Thu, 07 Nov 2024 07:23:03 +0000
Message-ID: <354150.rc1832173985@nixpkgs.nixlore.dev>
In-Reply-To: <354150.rc1832163866@nixpkgs.nixlore.dev>
References: <354150@nixpkgs.nixlore.dev> <354150.rc1832163866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354150#discussion_r1832173985
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pulumi/default.nix b/pkgs/development/python-modules/pulumi/default.nix
> @@ -22,9 +22,9 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [
>      semver
> -    protobuf
> +    protobuf4

Thanks for the review!
I see. AFAIK this package does not build with the latest version of Protobuf because of the compatibility with the abi, and all the dependent packages seem to be building now.
I will check if it is possible to change this, but I am unsure if it is fixable.
