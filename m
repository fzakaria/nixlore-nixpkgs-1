From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nzportable: init at 2.0.0-indev+20241012190425
Date: Tue, 05 Nov 2024 09:29:33 +0000
Message-ID: <312424.rc1829017219@nixpkgs.nixlore.dev>
In-Reply-To: <312424.patch.831c38e31987@nixpkgs.nixlore.dev>
References: <312424@nixpkgs.nixlore.dev> <312424.patch.831c38e31987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312424#discussion_r1829017219
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastcrc/default.nix b/pkgs/development/python-modules/fastcrc/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  version = "0.3.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-Tip1NZ2XpZRpu8vXdRPoAdPzZmqRaWKVePiAEsDy1/4=";
> +  };
> +in
> +python3.pkgs.buildPythonPackage {

```suggestion
buildPythonPackage {
```
Please use `buildPythonPackage` directly, since `python3.pkgs.buildPythonPackage` may cause a python version mismatch.
I mean, `nix-build -A python311Packages.fastcrc` causes the following error.
```
error: fastcrc should use `buildPythonPackage` or `toPythonModule` if it is to be part of the Python packages set.
```
