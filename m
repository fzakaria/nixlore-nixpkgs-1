From: "redxtech" <redxtech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: moondeck-buddy
Date: Fri, 24 Jan 2025 22:35:02 +0000
Message-ID: <354802.c2613523469@nixpkgs.nixlore.dev>
In-Reply-To: <354802@nixpkgs.nixlore.dev>
References: <354802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354802#issuecomment-2613523469
X-GitHub-Login: redxtech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using `/usr/bin/env steam` (or just `steam`) is possible but I don't think it's preferred. This also requires patching out a call to `QFile::exists`. This works but will break error messages when setting the path via config. And, while unlikely, it could cause issues in future versions as the code is expecting an absolute file path.

This makes sense. I'll leave it to `getExe steam`.

> Not patching it is always an option, but since the code expects an absolute path it would require something like a home-manager module to properly set the config value to the store path.

Yes definitely! Once this is merged, I can PR home-manager to add a module for this.

> I believe the best option is to patch using an absolute nix store path. The only downside is that this pulls in steam as a dependency when it may not be needed. Such as using flatpak steam or using a non nixos system.
> 
> This seems somewhat niche to me and if desired could be mitigated with `useNixSteam ? true` and `lib.optional`, but I would ask a maintainer what is preferred.

This makes sense. I've updated my PR to add the `useNixSteam` arg, and `lib.optionalString` to only patch the bin path when it is true.
 
> While I'm here, in your derivation `cmake` and `ninja` should be moved to `nativeBuildInputs`. Then remove `cmakeFlags`. I also don't think `pkg-config` is required, but may be wrong.

Moved those deps, and yeah it looks like `pkg-config` isn't required.

Thanks for the help! If you're at all interested, I can add you to the maintainers list on the package, so you can help approve and review updates for the package.
