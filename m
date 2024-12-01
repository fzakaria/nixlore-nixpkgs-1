From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.blink-cmp: add updateScript
Date: Sun, 01 Dec 2024 23:19:07 +0000
Message-ID: <358078.c2510298251@nixpkgs.nixlore.dev>
In-Reply-To: <358078@nixpkgs.nixlore.dev>
References: <358078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358078#issuecomment-2510298251
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage After doing some testing with `nix-update`, `useFetchCargoVendor`, and `cargoHash`, it looks like running `nix-update` will only update the version and hash for the `fetchFromGitHub` derivation, and not the `cargoHash` from the `rustPlatform.buildRustPackage` derivation.

Yes, this is indeed a tricky case of nested derivations...

> With this in mind, would it be preferred that I use nix-update within the `update.sh` to update the attributes it can, and use the custom logic to handle the `cargoHash`? Or would it be better to use the custom logic for both, since I will have to drop down to that anyway?

Honestly I am not too sure. I would say, just go ahead and try. Let's hope the simplest method works.
