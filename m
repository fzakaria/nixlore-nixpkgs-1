From: "j0lol" <j0lol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] notesnook: 2.6.1 -> 3.0.6
Date: Wed, 29 May 2024 11:31:22 +0000
Message-ID: <314730.r2085139655@nixpkgs.nixlore.dev>
In-Reply-To: <314730@nixpkgs.nixlore.dev>
References: <314730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314730#pullrequestreview-2085139655
X-GitHub-Login: j0lol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

MacOS build needs to be modified like so to use `_7zz` over `undmg`:
```nix
  darwin = stdenv.mkDerivation {
    inherit pname version src meta;

    nativeBuildInputs = [ _7zz ];

    sourceRoot = "Notesnook.app";

    # 7zz did not unpack in setup hook for some reason, done manually here
    unpackPhase = ''
      7zz x $src
    '';
    
    installPhase = ''
      mkdir -p $out/Applications/Notesnook.app
      cp -R . $out/Applications/Notesnook.app
    '';
  };
```

Other than that, seems ready for merge.
