From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pulumi: fix build
Date: Thu, 07 Nov 2024 09:28:13 +0000
Message-ID: <354150.rc1832344051@nixpkgs.nixlore.dev>
In-Reply-To: <354150.rc1832163866@nixpkgs.nixlore.dev>
References: <354150@nixpkgs.nixlore.dev> <354150.rc1832163866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354150#discussion_r1832344051
X-GitHub-Login: natsukium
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

Thanks for investigating.
Unfortunately, we need to mark this package as broken for now.
```
meta = {
  ...
  # https://github.com/pulumi/pulumi/issues/16828
  broken = versionAtLeast protobuf.version "5";
};
```
