From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vtk: 9.2.6 -> 9.4.2
Date: Fri, 23 May 2025 02:24:26 +0000
Message-ID: <407910.c2903073141@nixpkgs.nixlore.dev>
In-Reply-To: <407910@nixpkgs.nixlore.dev>
References: <407910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407910#issuecomment-2903073141
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix on otb is not a regression caused by upgrading vtk, building github:NixOS/nxipkgs/master#otb locally on my machine failed with the same error due to lack of "vcl_legacy_aliases.h" (which should be included only when Macro VNL_CONFIG_LEGACY_METHODS is true).
```
/build/source/Modules/Core/Mosaic/include/otbMosaicFunctors.h:61:22: error: there are no arguments to 'vcl_sqrt' that depend on a template parameter, so a declaration of 'vcl_sqrt' must be available [-fpermissive]
```
