From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse-actions-gui: init at 0.4.4
Date: Sun, 28 Jan 2024 00:59:39 +0000
Message-ID: <269518.c1913393393@nixpkgs.nixlore.dev>
In-Reply-To: <269518@nixpkgs.nixlore.dev>
References: <269518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269518#issuecomment-1913393393
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi hi. #265056 just got merged. Would you be interested in working on this together? If you aren't, I'd be happy to take it from here.

I'd be up to discuss how to deal with the duality of the two packages.

One option would be to keep them separate, as `mouse-actions` and `mouse-actions-gui`.
But then most of basic package data would be the same, so that's a bit of code duplication.

Another option would be to have only `mouse-actions`, but you can enable/disable the gui by overriding the package, with something like this:
`mouse-actions.override { withGui = false/true; }`
This would need the two packages to be combined into one file. They are quite different, as I the gui package is using `buildNpmPackage` with `cargoSetupHook` and `cargo-tauri` while the non-gui package is using the normal `buildRustPackage`.

Whichever option is chosen, we'd need to perhaps be able to override the `mouse-actions` package in `programs.mouse-actions`
Currently it's hard coded to `pkgs.mouse-actions` but in most other program modules, theres a `.package` attribute, in this case `programs.mouse-actions.package` would be the one needed to be added.

There's also the question of which package should be the default for the service (or for the combined package)
