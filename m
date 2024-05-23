From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matio: 1.5.26 -> 1.5.27
Date: Thu, 23 May 2024 20:54:36 +0000
Message-ID: <307671.c2128002117@nixpkgs.nixlore.dev>
In-Reply-To: <307671@nixpkgs.nixlore.dev>
References: <307671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307671#issuecomment-2128002117
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 307671` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- btc-rpc-explorer
- labplot
- mathematica
- mathematica-cuda
- mathematica-webdoc
- mathematica-webdoc-cuda
- python312Packages.sfepy
- python312Packages.sfepy.dist

  36 packages built:

- faircamp
- gnss-sdr
- haskellPackages.gi-vips
- haskellPackages.gi-vips.doc
- imaginary
- imgproxy
- joplin
- lemmy-ui
- matio
- nip2
- python311Packages.pyvips
- python311Packages.pyvips.dist
- python311Packages.pyvista
- python311Packages.pyvista.dist
- python311Packages.scooby
- python311Packages.scooby.dist
- python311Packages.sfepy
- python311Packages.sfepy.dist
- python312Packages.pyvips
- python312Packages.pyvips.dist
- python312Packages.pyvista
- python312Packages.pyvista.dist
- python312Packages.scooby
- python312Packages.scooby.dist
- qq
- rubyPackages.ruby-vips (rubyPackages_3_1.ruby-vips)
- rubyPackages_3_2.ruby-vips
- rubyPackages_3_3.ruby-vips
- ueberzugpp
- vips
- vips.bin
- vips.dev
- vips.devdoc
- vips.man
- vipsdisp
- ytfzf

`labplot` failure is new:
```
/build/labplot-2.10.1/src/backend/datasources/filters/MatioFilter.cpp: In static member function 'static QString MatioFilter::fileInfoString(const QString&)':
/build/labplot-2.10.1/src/backend/datasources/filters/MatioFilter.cpp:345:32: error: invalid conversion from 'char* const*' to 'char**' [-fpermissive]
  345 |         char** dir = Mat_GetDir(matfp, &n);
      |                      ~~~~~~~~~~^~~~~~~~~~~
      |                                |
      |                                char* const*
/build/labplot-2.10.1/src/backend/datasources/filters/MatioFilter.cpp: In member function 'void MatioFilterPrivate::parse(const QString&)':
/build/labplot-2.10.1/src/backend/datasources/filters/MatioFilter.cpp:553:32: error: invalid conversion from 'char* const*' to 'char**' [-fpermissive]
  553 |         char** dir = Mat_GetDir(matfp, &varCount);
      |                      ~~~~~~~~~~^~~~~~~~~~~~~~~~~~
      |                                |
      |                                char* const*
```
no backport
