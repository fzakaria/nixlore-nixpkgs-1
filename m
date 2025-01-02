From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.pydicom: 2.4.4 -> 3.0.1; unbreak
Date: Thu, 02 Jan 2025 19:06:58 +0000
Message-ID: <368584.rc1901179923@nixpkgs.nixlore.dev>
In-Reply-To: <368584.patch.b5b9581eeaaf@nixpkgs.nixlore.dev>
References: <368584@nixpkgs.nixlore.dev> <368584.patch.b5b9581eeaaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368584#discussion_r1901179923
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylibjpeg/default.nix b/pkgs/development/python-modules/pylibjpeg/default.nix
> @@ -29,6 +30,12 @@ buildPythonPackage rec {
>  
>    dependencies = [ numpy ];
>  
> +  optional-dependencies = {
> +    libjpeg = pylibjpeg-libjpeg;
> +    openjpeg = pylibjpeg-openjpeg;
> +    #rle = pylibjpeg-rle; # not in Nixpkgs

```suggestion
    libjpeg = [ pylibjpeg-libjpeg ];
    openjpeg = [ pylibjpeg-openjpeg ];
    #rle = [ pylibjpeg-rle ]; # not in Nixpkgs
```
