From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixForLinking: init
Date: Wed, 12 Mar 2025 16:57:13 +0000
Message-ID: <384099.c2718532102@nixpkgs.nixlore.dev>
In-Reply-To: <384099@nixpkgs.nixlore.dev>
References: <384099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384099#issuecomment-2718532102
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Mic92: Do you want packages that link against a specific version to use `nixVersions.nix_x_y`?

I believe this is what @Ericson2314 is suggesting, which seems to me like a bad idea for a couple reasons:

1. `nixVersions.nix_x_y` doesn't communicate intent. The intent is to link against `nixos/nix`, preferably the stable version.
2. `nixVersions.nix_x_y` obscures breakage and makes it harder to keep packages up to date. If package authors aren't notified when a Nix release breaks their build, their packages won't be fixed. As a result, it will become much harder to remove old `nixos/nix` versions from Nixpkgs. (This is one reason we still have Nix 2.3 in the tree.)
3. `nixVersions.nix_x_y` **makes it harder for the `nixos/nix` team to test new releases.** If there's not an obvious way to replace the `nixos/nix` version that packages are supposed to link against, there's not an obvious way to test releases to discover breakage.

Testability is one of the main motivations here — it's hard to test Lix HEAD if it breaks a bunch of packages that depend on the C++ API, and it's hard to test `nixos/nix` HEAD if it's difficult to upgrade (in a unified fashion via an overlay) packages that link against the `nixos/nix` C++ API.
