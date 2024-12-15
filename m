From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: add vtk-dicom module
Date: Sun, 15 Dec 2024 17:18:58 +0000
Message-ID: <317335.rc1885772808@nixpkgs.nixlore.dev>
In-Reply-To: <317335.rc1714016201@nixpkgs.nixlore.dev>
References: <317335@nixpkgs.nixlore.dev> <317335.rc1714016201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317335#discussion_r1885772808
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
> @@ -93,6 +108,12 @@ in stdenv.mkDerivation {
>      ++ optionals enablePython [
>        "-DVTK_WRAP_PYTHON:BOOL=ON"
>        "-DVTK_PYTHON_VERSION:STRING=${pythonMajor}"
> +    ]
> +    ++ optionals enableVtkDicom [
> +      "-DVTK_ENABLE_REMOTE_MODULES=YES"

It's actually [enabled by default](https://docs.vtk.org/en/latest/build_instructions/build_settings.html), so removed it.
