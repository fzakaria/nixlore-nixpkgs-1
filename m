From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: localsend-rs
Date: Wed, 03 Apr 2024 20:13:48 +0000
Message-ID: <300784.c2035497656@nixpkgs.nixlore.dev>
In-Reply-To: <300784@nixpkgs.nixlore.dev>
References: <300784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300784#issuecomment-2035497656
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here's a derivation that builds successfully, but i was unable to use the built command to actually send files.

```nix
{ lib
, rustPlatform
, fetchFromGitHub
, openssl
, pkg-config
}:
rustPlatform.buildRustPackage {
  pname = "localsend-rs";
  version = "0-unstable-2024-04-03";

  src = fetchFromGitHub {
    owner = "zpp0196";
    repo = "localsend-rs";
    rev = "358c70ed7c293baaef97e3c9e4dc7cd6f5bc52b4";
    hash = "sha256-OUZ1QKV2VqTpkaGqcQyjFAYpcYmMQLU0Wvln+XO5nx0=";
  };

  cargoHash = "sha256-iBTuF5IHBPKphkecfFR1Hs4qyAFW0QuKkJbt+g6hwjw=";

  nativeBuildInputs = [ pkg-config ];
  buildInputs = [ openssl ];

  meta = {
    description = "CLI implementation of localsend";
    homepage = "https://github.com/zpp0196/localsend-rs";
    maintainers = with lib.maintainers; [ binarycat ];
    platforms = lib.platforms.unix;
    license = lib.licenses.mit;
    mainProgram = "localsend";
  };
}
```

a few things i noticed:
1. the localsend-rs repo only has 10 commits
2. the "send" command does not seem to have a way to specify where to send the files to
3. the built command is named `localsend`, which is the same as the gui version, meaning the two could not coexist on the same system (generally you should only do this if two programs have identical CLI interfaces)

these factors make me believe this command is not actually finished or in a usable state.
