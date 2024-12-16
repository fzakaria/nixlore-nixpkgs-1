From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: add vtk-dicom module
Date: Mon, 16 Dec 2024 04:19:08 +0000
Message-ID: <317335.rc1886144483@nixpkgs.nixlore.dev>
In-Reply-To: <317335.rc1714014301@nixpkgs.nixlore.dev>
References: <317335@nixpkgs.nixlore.dev> <317335.rc1714014301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317335#discussion_r1886144483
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

I think it's probably fine here also?
