From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epson_201310w: init at 1.0.1
Date: Thu, 29 May 2025 08:22:41 +0000
Message-ID: <411842.r2877445685@nixpkgs.nixlore.dev>
In-Reply-To: <411842@nixpkgs.nixlore.dev>
References: <411842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411842#pullrequestreview-2877445685
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Welcome and thank you for contributing to nixpkgs!

#### Review per https://github.com/NixOS/nixpkgs/tree/4faa5f5321320e49a78ae7848582f684d64783e9/pkgs#package-updates

##### Reviewed points

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [x] executables tested on `x86_64-linux`
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] `meta.mainProgram` is set, if applicable.
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden
- [x] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored

##### Possible improvements

*   The fixup commits [should be squashed](https://github.com/NixOS/nixpkgs/blob/4faa5f5321320e49a78ae7848582f684d64783e9/CONTRIBUTING.md#commit-conventions) into the "init at 1.0.1" commit
*   We should probably also substitute the path to `Epson_201310w.1.data` in the PPD file.  ...but I don't know when that file is needed and how it is found then.
*   Just a thought: Maybe the `watermark` and `resource` files should better be placed in some directory like `${out}/share/epson_201310w/{watermark,resource}` to avoid path conflicts if this package is combined with similar packages in `services.printing.drivers`.  This doesn't have to be done, and there might be reasons to not do it (e.g. might harm the way the driver finds these files).

##### Comments

Tested after rebasing onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/4faa5f5321320e49a78ae7848582f684d64783e9): The driver produces output data without error.  (I can't test any further due to lack of hardware).
