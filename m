From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kindle Comic Converter (kcc) : 5.5.1 -> 7.3.3
Date: Sun, 01 Dec 2024 20:16:33 +0000
Message-ID: <323382.c2510234623@nixpkgs.nixlore.dev>
In-Reply-To: <323382@nixpkgs.nixlore.dev>
References: <323382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323382#issuecomment-2510234623
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Thanks for working on this! I just wanted to play around with `kcc` and saw it was in sore need of an update. Much appreciated!
> > I don't think anything in my review is a blocker, just some improvements.
> > It would be nice to add auto-update passthru sections for both packages and a passthru version test for `kcc`, which would look like this for `kcc`.
> > ```
> >   passthru = {
> >     tests.version = testers.testVersion {
> >       package = kcc;
> >     };
> >     updateScript = nix-update-script { };
> >   };
> > ```
> 
> Can you elaborate on this please? I am not sure to understand what it does.

Of course! First, the `tests.version` part won't actually work in this case and should be omitted. That part runs `--version` on the main program of the package to verify that the build version matches the version of the package. `kcc` doesn't support a `--version` flag, so that won't actually work, my bad. The `tests.version` key is documented [here](https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/passthru.chapter.md#package-tests-var-passthru-tests-packages) and in greater detail [here](https://github.com/NixOS/nixpkgs/blob/master/doc/build-helpers/testers.chapter.md#check-a-program-version-using-all-the-default-values).

The `updateScript` portion indicates that the package should be updated automatically. The `r-ryantm` bot will automatically check for updates when this is enabled and create a PR to update the package to the latest version. For sources from GitHub, the `nix-update-script` works in my experience. This is documented briefly [here](https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/passthru.chapter.md#passthruupdatescript-var-passthru-updatescript) and in greater detail in the pkgs/README.md file [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates).
