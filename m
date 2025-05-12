From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyzstd: 0.16.2 -> 0.17.0
Date: Mon, 12 May 2025 18:13:33 +0000
Message-ID: <406283.rc2085201638@nixpkgs.nixlore.dev>
In-Reply-To: <406283.rc2084172004@nixpkgs.nixlore.dev>
References: <406283@nixpkgs.nixlore.dev> <406283.rc2084172004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406283#discussion_r2085201638
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyzstd/default.nix b/pkgs/development/python-modules/pyzstd/default.nix
> @@ -25,8 +28,17 @@ buildPythonPackage rec {
>          --replace-fail '"setuptools>=64,<74"' '"setuptools"'
>    '';
> 
> +  dependencies = [
> +    typing-extensions
> +  ];
> +
>    nativeBuildInputs = [

I actually read it beforehand, that's why I was confused by your comment. You pointed out that `typing-extensions` is not a runtime dependency, which is true. According to [the docs](https://nixos.org/manual/nixpkgs/unstable/#buildpythonpackage-function), `dependencies` is for packages that are listed in `install_requires` (https://github.com/Rogdham/pyzstd/blob/475f1c0ee10fd58cc28aa296fccc1aaf7e54fee9/setup.py#L207). I guess I'll revert my commit then?
