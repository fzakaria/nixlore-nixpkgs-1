From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.imgtool: remove
Date: Wed, 09 Oct 2024 17:26:01 +0000
Message-ID: <347346.rc1793899060@nixpkgs.nixlore.dev>
In-Reply-To: <347346.rc1793855603@nixpkgs.nixlore.dev>
References: <347346@nixpkgs.nixlore.dev> <347346.rc1793855603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347346#discussion_r1793899060
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -268,6 +268,7 @@ mapAliases ({
>    imdbpy = throw "imdbpy has been renamed to cinemagoer"; # added 2022-08-08
>    image-match = throw "image-match has been removed because it is no longer maintained"; # added 2023-06-10
>    imgaug = throw "imgaug has been removed as it is no longer maintained"; # added 2023-07-10
> +  imgtool = throw "imgtool has been promoted to a top-level attribute name: `mcuboot-imgtool`"; # added 2024-10-09

Nope, it doesn't:

```
imgtool should use `buildPythonPackage` or `toPythonModule` if it is to be part of the Python packages set.
```

Which is expected since this is no longer a Python package (and should never have been).
