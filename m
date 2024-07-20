From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brother-dcpl2550dw: init at 4.0.0-1
Date: Sat, 20 Jul 2024 07:43:06 +0000
Message-ID: <321125.c2241005873@nixpkgs.nixlore.dev>
In-Reply-To: <321125@nixpkgs.nixlore.dev>
References: <321125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321125#issuecomment-2241005873
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Review per https://github.com/NixOS/nixpkgs/blob/b59dfac3c65d7ccc12426527553c9250cb71e90a/pkgs/README.md#new-packages

Thanks for your contribution to nixpkgs!

##### Reviewed points

- [x] package path fits guidelines: *seems ok if moving to `by-name` is not an option (see below)*
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on *x86-64*
- [ ] ~~executables tested on ARCHITECTURE~~ *(not tested)*
- [x] `meta.description` is set and fits guidelines
- [ ] `meta.license` fits upstream license: *no*
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [ ] `meta.mainProgram` is set, if applicable.
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden
- [x] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored

##### Possible improvements

*   I suggest to resolve most of the constant values (like `model` and `MODEL`) as they probably never change within this derivation.  The few that might change (like `version`) can be defined inside the `mkDerviation` attribute set and then be referenced by a `finalAttrs` recursion (you can find examples for the `finalAttrs` pattern in other derivations in nixpkgs).

*   In the `driver` output, there is a broken symlink in `etc`.  That's probably a typo where this symlink is created.

*   The `gpl2` license is deprecated (some info here: https://github.com/NixOS/nixpkgs/pull/305036 ).  The `paperconfigml2` and `lpdwrapper` files in the source archive state `...either version 2 of the License, or (at your option) any later version`.  So it would be `gpl2Plus`.

*   The `installPhase` of the `cupswrapper` should be indented.

*   There are some message in the build log that might need attention:

    *   Can the error `dpkg-deb: error: --extract needs a target directory.` from the build log be resolved?  Maybe the `unpackCmd` isn't necessary at all, as the `dpkg` setuphook takes care of unpacking the archive.
    *   `'--replace' is deprecated, use --replace-{fail,warn,quiet}.` for `substituteInPlace`.

*    There is currently a movement to move away from `sha256="..."` hashes to `hash="sha256-..."` SRI hashes: https://github.com/NixOS/nixpkgs/issues/325892 .  It might be more future-proof to use an SRI hash.

##### Comments

*    Are you sure that both derivations are independent of each other?  The file `opt/brother/Printers/DCPL2550DW/cupswrapper/.lpdwrapper-wrapped` in the `cupswrapper` references `brprintconflsr3` and `lpdfilter` and apparently attempts to execute these files as binaries.  The `driver` drivation has executable files with these names, which makes me think that `cupswrapper` needs `driver`.
    In that case, the `lpdwrapper` should be patched so it can find those files, which also makes `driver` a runtime dependency of `cupswrapper`.  And with this constellation, and given that both derivations already share a lot of build code, it might be better to create one derivation.  This would shorten the build recipe a lot.  Then you should also move it to `by-name`.  If there is a realistic scenario where one would need the `driver`, but not the `cupswrapper`, this derivation could also be structured as a multi-output derivation.

*    I don't know how to use this package (I also don't have the hardware, but even then I probably wouldn't now).  I suggest to add some infos, either as comment in the build recipe file, or in `meta.longDescription`.
