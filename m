From: "greed42" <greed42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opentelemetry-collector-contrib unable to start since update to nixos 24.11
Date: Tue, 31 Dec 2024 14:41:30 +0000
Message-ID: <368321.c2566504021@nixpkgs.nixlore.dev>
In-Reply-To: <368321@nixpkgs.nixlore.dev>
References: <368321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368321#issuecomment-2566504021
X-GitHub-Login: greed42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround, in 24.11 I'm using an overlay to pick the unstable 0.114 package for versions [0.112, 0.114), and let the original one through for all other cases:

```
nixpkgs.overlays = [
    (final: prev: {
      opentelemetry-collector-contrib =
        let
          pkg = prev.opentelemetry-collector-contrib;
        in
        if final.lib.versionOlder pkg.version "0.112" || final.lib.versionAtLeast pkg.version "0.114"
        then pkg
        else
          let
            commit = "17ddfd8ca1090321149a6d857110fd8eee856569";
            opentelemetry-collector-builder = final.callPackage
              (final.fetchurl {
                url = "https://github.com/NixOS/nixpkgs/raw/${commit}/pkgs/tools/misc/opentelemetry-collector/builder.nix";
                hash = "sha256-A46CZH8wQLDix3nYTWPx8ZJJoKbu0Nu36eTW5361TvU=";
              })
              { };
            opentelemetry-collector-releases = final.callPackage
              (final.fetchurl {
                url = "https://github.com/NixOS/nixpkgs/raw/${commit}/pkgs/tools/misc/opentelemetry-collector/releases.nix";
                hash = "sha256-JBWakNxHDPI3vSdhBoZ+WQn5adahV1iigOOTm0fjrkQ=";
              })
              { inherit opentelemetry-collector-builder; };
          in
          opentelemetry-collector-releases.otelcol-contrib;
    })
  ];
```

The [commit](https://github.com/NixOS/nixpkgs/commit/17ddfd8ca1090321149a6d857110fd8eee856569) also has the Darwin build fix.
