From: "Fryuni" <Fryuni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Playwright from nixpkgs fails to spawn bundled browsers on intel mac (Bad CPU type in executable)
Date: Fri, 13 Sep 2024 02:57:59 +0000
Message-ID: <267894.c2347942216@nixpkgs.nixlore.dev>
In-Reply-To: <267894@nixpkgs.nixlore.dev>
References: <267894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267894#issuecomment-2347942216
X-GitHub-Login: Fryuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a cache builder problem. The [`installPhase` of the Mac browsers](https://github.com/NixOS/nixpkgs/blob/29bbeaf80ecd67b426e750d78242c9b4facd7275/pkgs/development/web/playwright/driver.nix#L196-L204) don't inform Playwright that it should install the x86_64 or ARM variation, it will install the appropriate for the running system. I'm not sure if Playwright even has support for this.

It seems the Nixpkgs cache was built from an ARM machine, so the cached value is that. Calling `nix build --rebuild` after having it downloaded from the cache shows this:
```sh
nix build --rebuild --no-link --print-out-paths github:NixOs/nixpkgs/master#playwright-driver.browsers
error: derivation '/nix/store/h2ncfbh6chdhmlk65q507f399w53b3ms-playwright-browsers-1.46.0.drv' may not be deterministic: output '/nix/store/017smsi4l4qr9r5f082myi5621rzql7r-playwright-browsers-1.46.0' differs
```
