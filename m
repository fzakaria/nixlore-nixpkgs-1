From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: add vtk-dicom module
Date: Mon, 12 Aug 2024 15:42:22 +0000
Message-ID: <317335.rc1714016201@nixpkgs.nixlore.dev>
In-Reply-To: <317335.patch.19cbd92b85fe@nixpkgs.nixlore.dev>
References: <317335@nixpkgs.nixlore.dev> <317335.patch.19cbd92b85fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317335#discussion_r1714016201
X-GitHub-Login: bcdarwin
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

Shouldn't this be a bit narrower e.g. just enabling vtkDICOM, or is VTK_ENABLE_REMOTE_MODULES necessary for some reason?
