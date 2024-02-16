From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ptouch-driver: init at 1.7.0
Date: Fri, 16 Feb 2024 17:36:00 +0000
Message-ID: <289111.c1948960374@nixpkgs.nixlore.dev>
In-Reply-To: <289111@nixpkgs.nixlore.dev>
References: <289111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289111#issuecomment-1948960374
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Review per https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#new-packages

##### Reviewed points

- [ ] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86-64
- [ ] executables tested on ARCHITECTURE
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [ ] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden
- [x] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored


##### Possible improvements

*   Not sure about the license.  The top comment in `rastertoptch.c` claims

    > ptouch-driver is free software; you can redistribute it and/or modify it under the terms of the GNU General Public License as published by the Free Software Foundation; either version 2 of the License, or (at your option) any later version.

    Maybe GPL2+ is more fitting.

*   `patchPpdFilesHook` is only used at build time and should be placed in `nativeBuildInputs`.

*   This package merely creates about 40 ppd files.  I suggest to reduce the `-n` value for `xargs` from `64` to `4` for more parallelism in `postFixup`.

Looks good otherwise.  Thanks for this package!
