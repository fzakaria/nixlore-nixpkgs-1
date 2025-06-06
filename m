From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otb: include legacy vcl header file
Date: Fri, 06 Jun 2025 10:43:13 +0000
Message-ID: <410844.c2948849279@nixpkgs.nixlore.dev>
In-Reply-To: <410844@nixpkgs.nixlore.dev>
References: <410844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410844#issuecomment-2948849279
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have tried at first priority. But this setting will not work on two aspects:
> 
> 1. Itk has manualy force VNL_CONFIG_LEGACY_METHODS to be false in its cmake config file.
> 2. VNL_CONFIG_LEGACY_METHODS is defined in vnl_config.h and used in vcl_compiler.h separately, you have to include vnl_config.h before vcl_compiler.h in every header files before using vcl_compiler.

Indeed it seems  ITK has this forced to be off in the [cmake]( https://github.com/InsightSoftwareConsortium/ITK/blob/1fc47c7bec4ee133318c1892b7b745763a17d411/Modules/ThirdParty/VNL/CMakeLists.txt#L25). I would have preferred that we enable that in the CMake [c.f](https://github.com/NixOS/nixpkgs/pull/414430). Technically we can also do a `substituteInPlace` to modify that CMake option but anyways, as the current solution works for let this be there. 

I'll open an issue upstream regarding this possibly.
