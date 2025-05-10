From: "phucisstupid" <phucisstupid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sbarlua: init at 0-unstable-2024-10-12
Date: Sat, 10 May 2025 04:34:36 +0000
Message-ID: <389411.c2868351122@nixpkgs.nixlore.dev>
In-Reply-To: <389411@nixpkgs.nixlore.dev>
References: <389411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389411#issuecomment-2868351122
X-GitHub-Login: phucisstupid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
  buildInputs = with pkgs;
    [
      gcc
      readline
    ]
    ++ lib.optionals stdenv.hostPlatform.isDarwin [
      darwin.apple_sdk.frameworks.CoreFoundation
    ];

  buildPhase = ''
    make bin/sketchybar.so
  '';

  installPhase = ''
    mkdir -p $out/lib
    mv bin/sketchybar.so $out/lib/sketchybar.so
  '';
```
