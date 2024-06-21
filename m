From: "jordan-bravo" <jordan-bravo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meta.mainProgram set to nonexisting executable for some packages
Date: Fri, 21 Jun 2024 20:46:54 +0000
Message-ID: <298509.c2183434494@nixpkgs.nixlore.dev>
In-Reply-To: <298509@nixpkgs.nixlore.dev>
References: <298509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298509#issuecomment-2183434494
X-GitHub-Login: jordan-bravo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using a caddy plugin.  I have a nixos file I've created with the following content:
```nix
# sovserv/caddy.nix
{ pkgs, config, plugins, ... }:

with pkgs;

stdenv.mkDerivation rec {
  pname = "caddy";
  # https://github.com/NixOS/nixpkgs/issues/113520
  version = "latest";
  dontUnpack = true;

  nativeBuildInputs = [ git go xcaddy ];

  configurePhase = ''
    export GOCACHE=$TMPDIR/go-cache
    export GOPATH="$TMPDIR/go"
  '';

  buildPhase =
    let
      pluginArgs = lib.concatMapStringsSep " " (plugin: "--with ${plugin}") plugins;
    in
    ''
      runHook preBuild
      ${xcaddy}/bin/xcaddy build latest ${pluginArgs}
      runHook postBuild
    '';


  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin
    mv caddy $out/bin
    runHook postInstall
  '';
}
```

Note: this warning was not occurring prior to updating my flake input of `nixos-unstable` today.  The previous time that it was updated was approximately 3 weeks ago, to put a timeframe on it.
