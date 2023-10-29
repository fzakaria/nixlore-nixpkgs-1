From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bip32: init at 3.4
Date: Sun, 29 Oct 2023 20:25:31 +0000
Message-ID: <263636.c1784216232@nixpkgs.nixlore.dev>
In-Reply-To: <263636@nixpkgs.nixlore.dev>
References: <263636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263636#issuecomment-1784216232
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package path fits guidelines
- [ ] package name fits guidelines
- [ ] package version fits guidelines
- [x] package build on x86-64
- [ ] executables tested on ARCHITECTURE
- [x] `meta.description` is set and fits guidelines
- [ ] `meta.license` fits upstream license
- [ ] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [ ] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden
- [x] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
- [x] patches that are remotely available are fetched with `fetchpatch`

##### Possible improvements

*   Maybe adding the package `python-bip32` and adding the missing dependencies to `ledger-bitcoin` could be two separate commits.
*   Is the license correct?  https://github.com/darosior/python-bip32/blob/1492d39312f1d9630363c292f6ab8beb8ceb16dd/LICENCE looks like `bsd3` (or is this the same as MIT ?).

##### Comments

I tested the pull request at hand by building `electrum` with it (via `ledger-bitcoin`): It starts, and viewing transactions and accounts seems to work flawlessly (I didn't *create* any transactions though).  Due to this, I recommend this pull request to be merged to unbreak `electrum` on `master`.

(Note: This review is based on the branch `ba10d73`)
