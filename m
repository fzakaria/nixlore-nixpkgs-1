From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nodePackages.pnpm: 8.15.5 -> 9.1.0
Date: Thu, 16 May 2024 13:23:41 +0000
Message-ID: <305026.c2115237332@nixpkgs.nixlore.dev>
In-Reply-To: <305026@nixpkgs.nixlore.dev>
References: <305026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305026#issuecomment-2115237332
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another alternative could be to move pnpm as a top-level package
```nix
# pkgs/by-name/pn/pnpm/package.nix
{ lib, stdenvNoCC, fetchurl, nodejs-slim, withNode ? false, testers }:

stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "pnpm";
  version = "9.1.1";

  src = fetchurl {
    url = "https://registry.npmjs.org/pnpm/-/pnpm-${finalAttrs.version}.tgz";
    hash = "sha256-lVHoA9y3oYOf31QWFTqEQGDHvOATIYzoI0EFMlBKwQs=";
  };

  buildInputs = lib.optionals withNode [ nodejs-slim ];

  installPhase = ''
    runHook preInstall

    mkdir -p $out/{bin,libexec}
    cp -R . $out/libexec/pnpm
    ln -s $out/libexec/pnpm/bin/pnpm.cjs $out/bin/pnpm
    ln -s $out/libexec/pnpm/bin/pnpx.cjs $out/bin/pnpx

    runHook postInstall
  '';

  passthru = {
    tests.version = lib.optionalAttrs withNode (testers.testVersion {
      package = finalAttrs.finalPackage;
    });
  };

  meta = with lib; {
    description = "Fast, disk space efficient package manager";
    homepage = "https://pnpm.io/";
    license = licenses.mit;
    platforms = platforms.all;
    maintainers = [ ];
  };
})
```

So packages that require pnpm 8.x, can just override it
