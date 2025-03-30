From: "tmuehlbacher" <tmuehlbacher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muon: 0.2.0 -> 0.4.0
Date: Sun, 30 Mar 2025 03:08:12 +0000
Message-ID: <391905.c2764358537@nixpkgs.nixlore.dev>
In-Reply-To: <391905@nixpkgs.nixlore.dev>
References: <391905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391905#issuecomment-2764358537
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I started working on this (see [master...GaetanLepage:nixpkgs:muon](https://github.com/NixOS/nixpkgs/compare/master...GaetanLepage:nixpkgs:muon)). I did not manage to get the tests working...

I get a little further when changing `postUnpack` on your branch to this (adapted from `subprojects/*.wrap` files in muon source tree).

```nix
  postUnpack =
    let
      # URLs manually extracted from subprojects directory
      meson-docs-wrap = fetchurl {
        name = "meson-docs-wrap";
        url = "https://github.com/muon-build/meson-docs/archive/5bc0b250984722389419dccb529124aed7615583.tar.gz";
        hash = "sha256-5MmmiZfadCuUJ2jy5Rxubwf4twX0jcpr+TPj5ssdSbM=";
      };

      meson-tests-wrap = fetchurl {
        name = "meson-tests-wrap";
        url = "https://github.com/muon-build/meson-tests/archive/591b5a053f9aa15245ccbd1d334cf3f8031b1035.tar.gz";
        hash = "sha256-6GXfcheZyB/S/xl/j7pj5EAWtsmx4N0fVhLPMJ2wC/w=";
      };
    in
    ''
      mkdir -p $sourceRoot/subprojects/meson-docs
      pushd $sourceRoot/subprojects/meson-docs
      ${lib.optionalString buildDocs "tar xvf ${meson-docs-wrap} --strip-components=1"}
      popd

      mkdir -p $sourceRoot/subprojects/meson-tests
      pushd $sourceRoot/subprojects/meson-tests
      tar xvf ${meson-tests-wrap} --strip-components=1
      popd
    '';
```

Not sure if a refactor as big as yours doesn't discard a bit too much from the previous work.

Also since muon apparently uses the meson test suite (as seen in wrap), we probably need all of the adaptations from the meson package to make check phase work, uff.
