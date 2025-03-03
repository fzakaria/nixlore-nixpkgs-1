From: "Electrostasy" <Electrostasy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mullvad: 2025.3 fails to build
Date: Mon, 03 Mar 2025 17:44:30 +0000
Message-ID: <385996.c2695122774@nixpkgs.nixlore.dev>
In-Reply-To: <385996@nixpkgs.nixlore.dev>
References: <385996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385996#issuecomment-2695122774
X-GitHub-Login: Electrostasy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But even so, if I specifically disable fetching submodules in the fetcher, it should not fetch them, right? It should then be possible to modify the submodules after fetching, and then fetch the submodules.

I read there are some oddities regarding use of `overrideAttrs` on `rustPlatform.buildRustPackage`, but afaik, it's mainly related to `cargoDeps`, `cargoHash` and similar attributes. I might have to checkout nixpkgs and try it there directly.

Edit: I ran into other errors related to libwg while trying the above, but it does seem likely to me it's some weirdness with overriding and mullvad *should* build if we update to 2025.4 in nixpkgs. With overrides it still seems to checkout the bad submodule revision containing apisocks5.
