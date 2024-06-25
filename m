From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.ffcv: fix tests
Date: Tue, 25 Jun 2024 00:06:52 +0000
Message-ID: <322042.rc1651787629@nixpkgs.nixlore.dev>
In-Reply-To: <322042.rc1650764484@nixpkgs.nixlore.dev>
References: <322042@nixpkgs.nixlore.dev> <322042.rc1650764484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322042#discussion_r1651787629
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffcv/default.nix b/pkgs/development/python-modules/ffcv/default.nix
> @@ -27,13 +36,9 @@ buildPythonPackage rec {
>    # See https://github.com/libffcv/ffcv/issues/159.
>    postPatch = ''
>      substituteInPlace setup.py \

This is what I had in there

```
pythonRemoveDeps = [
  "assertpy"
  "fastargs"
  "opencv-python"
  "psutil"
];
```
