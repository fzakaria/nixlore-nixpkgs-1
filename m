From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trainer: fix build
Date: Sun, 26 May 2024 00:40:26 +0000
Message-ID: <314698.rc1614975391@nixpkgs.nixlore.dev>
In-Reply-To: <314698.patch.e54355ea2046@nixpkgs.nixlore.dev>
References: <314698@nixpkgs.nixlore.dev> <314698.patch.e54355ea2046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314698#discussion_r1614975391
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trainer/default.nix b/pkgs/development/python-modules/trainer/default.nix
> @@ -30,6 +32,16 @@ buildPythonPackage {
>      hash = "sha256-z6TOzWqE3NytkdG3nUzh9GpFVGQEXFyzSQ8gvdB4wiw=";
>    };
>  
> +  patches = lib.optionals (pythonAtLeast "3.12") [

```suggestion
  patches = [
```
Patches should be applied as unconditionally as possible.
Otherwise, they may make maintenance unnecessarily hard.
