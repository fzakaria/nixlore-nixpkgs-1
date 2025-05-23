From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vtk: 9.2.6 -> 9.4.2
Date: Fri, 23 May 2025 03:16:21 +0000
Message-ID: <407910.c2903128527@nixpkgs.nixlore.dev>
In-Reply-To: <407910@nixpkgs.nixlore.dev>
References: <407910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407910#issuecomment-2903128527
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is still entirely undiffable. Please move existing vtk packaging to unversioned paths _first_, _then_ apply your changes on top.

The style of vtk-9.4.2 is different from vtk-9.2.6 in that
1. use finalAttrs:
2. avoid with lib;
3. use cmakeBool/cmakeFeatures;
4. use mkPythonMetaPackage to add python dist-info rather than use a legacy egg file;

The buildInPuts/cmakeFlages/patches in vtk-9.4.2 are inspired by those recipe in homebrew/archlinux and the source file of vtk.

I did not start my vtk-9.4.2 recipe referring to the old one defined in nixpkgs, as some buildInputs, configureFlags and patches are originated from old version of vtk<9.2.6 that does not actually work. So I instantiate a new recipe in my private repo [qbisi/nur-fem](https://github.com/qbisi/nur-fem) and test those packages in a small scope related to vtk.

That's why vtk-9.4.2 is undiffable with vtk-9.2.6 even if i apply my change on top of the default.nix file.
