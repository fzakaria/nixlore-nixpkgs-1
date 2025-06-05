From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otb: include legacy vcl header file
Date: Thu, 05 Jun 2025 21:00:19 +0000
Message-ID: <410844.c2946231366@nixpkgs.nixlore.dev>
In-Reply-To: <410844@nixpkgs.nixlore.dev>
References: <410844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410844#issuecomment-2946231366
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vcl_* is defined directly in "${otb-itk}/include/ITK-5.3/vcl_legacy_aliases.h"
it will be included in "vcl_compiler.h" header when MACRO VNL_CONFIG_LEGACY_METHODS is defined,
I guess the build failure indicate that "vcl_compiler.h" is included once before without VNL_CONFIG_LEGACY_METHODS defined.
That might explain why "vcl_legacy_aliases.h" is not included and  vcl_* is not defined.

So the final fixup is to just include "vcl_legacy_aliases.h" in "otbMosaicFunctors.h" directly.
