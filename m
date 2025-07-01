From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: add vtk-dicom module
Date: Tue, 01 Jul 2025 06:13:15 +0000
Message-ID: <317335.rc2176513350@nixpkgs.nixlore.dev>
In-Reply-To: <317335.patch.19cbd92b85fe@nixpkgs.nixlore.dev>
References: <317335@nixpkgs.nixlore.dev> <317335.patch.19cbd92b85fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317335#discussion_r2176513350
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
> @@ -25,6 +27,7 @@
>    enablePython ? false,
>    python ? throw "vtk: Python support requested, but no python interpreter was given.",
>    enableEgl ? false,
> +  enableVtkDicom ? true,

If a solution can not be found/tested, consider:
```suggestion
	# fatal error: 'sqlite3.h' file not found
  enableVtkDicom ? !stdenv.hostPlatform.isDarwin,
```
