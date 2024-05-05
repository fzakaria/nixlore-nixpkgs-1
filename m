From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Sun, 05 May 2024 11:01:20 +0000
Message-ID: <290715.c2094758860@nixpkgs.nixlore.dev>
In-Reply-To: <290715@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#issuecomment-2094758860
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated all derivations that used a custom pnpm fetcher to use `fetchPnpmDeps` instead. They all build and run fine in my own testing.

Additionally, I have refactored `fetchPnpmDeps` itself. For one, it is now versioned for the latest supported lockfile. `pnpmConfigHook` is also versioned (accessible as an attribute under the versioned function). `pnpmConfigHook` now supports `pnpmRoot` for situations where the Node project is not stored in `sourceRoot`.

It remains to be seen if this versioning is a good way to go. Perhaps the versioning should just start at 1 and increase each time there is a pnpm update that changes the store output.

For pinning pnpm, I also had to change the way `nodeEnv.buildNodePackage` used derivation args, as previously it was not possible to override the `src` attribute of a derivation in `pkgs.nodePackages`.
