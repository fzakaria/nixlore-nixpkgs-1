From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: 2023-final -> 2024.20241027
Date: Sat, 09 Nov 2024 15:28:35 +0000
Message-ID: <351790.rc1835433118@nixpkgs.nixlore.dev>
In-Reply-To: <351790.patch.7cd5f8cda004@nixpkgs.nixlore.dev>
References: <351790@nixpkgs.nixlore.dev> <351790.patch.7cd5f8cda004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351790#discussion_r1835433118
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix

The following addition to `core-big.preConfigure` fixes the problems with the opentype-fonts.xelatex test on Darwin.
```nix
# force XeTeX to use fontconfig instead of Core Text so that fonts can be made available via FONTCONFIG_FILE
+ lib.optionalString stdenv.isDarwin ''
  export kpse_cv_have_ApplicationServices=no
''
```
