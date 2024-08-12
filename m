From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: add vtk-dicom module
Date: Mon, 12 Aug 2024 15:41:12 +0000
Message-ID: <317335.rc1714014301@nixpkgs.nixlore.dev>
In-Reply-To: <317335.patch.19cbd92b85fe@nixpkgs.nixlore.dev>
References: <317335@nixpkgs.nixlore.dev> <317335.patch.19cbd92b85fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317335#discussion_r1714014301
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
> @@ -48,6 +61,8 @@ in stdenv.mkDerivation {
>        GLUT
>      ] ++ optionals enablePython [
>        python
> +    ] ++ optionals enableVtkDicom [
> +      (gdcm.override { enableVTK = false; })

maybe we should consider lifting this to e.g. all-packages.nix say by defining vtkWithGdcm or similar, but I think it's fine?
