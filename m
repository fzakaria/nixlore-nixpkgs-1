From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] libsoup_2_4: Rename from libsoup
Date: Tue, 03 Dec 2024 21:57:32 +0000
Message-ID: <360908.c2515633285@nixpkgs.nixlore.dev>
In-Reply-To: <360908@nixpkgs.nixlore.dev>
References: <360908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360908#issuecomment-2515633285
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably do the same as we did with the attribute name rename of webkitgtk:

- Change cabal2nix to emit versioned attributes where the ABI version is statically known, but otherwise emit a dependency on a generic `libsoup` attribute (may it exist in nixpkgs or not). C.f. <https://github.com/NixOS/cabal2nix/pull/629>.
- In the cases where no versioned attribute was generated, manually add overrides to `configuration-common.nix`: `pkg = super.pkg.override { libsoup = pkgs.…; }`. (I think with webkitgtk we didn't need to do this because all relevant packages use pkg-config which has the ABI version in the pc module name.)
