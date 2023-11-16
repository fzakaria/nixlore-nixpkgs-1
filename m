From: "W1M0R" <W1M0R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlas: 0.14.1 -> 0.15.0
Date: Thu, 16 Nov 2023 12:32:46 +0000
Message-ID: <267409.c1814353365@nixpkgs.nixlore.dev>
In-Reply-To: <267409@nixpkgs.nixlore.dev>
References: <267409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267409#issuecomment-1814353365
X-GitHub-Login: W1M0R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, it looks like you are right:

1. https://atlasgo.io/cli-reference#distributed-binaries

![image](https://github.com/NixOS/nixpkgs/assets/618853/a026ae9e-b8da-4b34-97b3-517d671218e1)

For those who need the cloud features, this derivation does the trick:

```nix
{ stdenv, fetchurl, lib, autoPatchelfHook }:


stdenv.mkDerivation rec {
    owner = "ariga";
    pname = "atlas";
    version = "0.15.0";

    src = fetchurl {
        url = "https://release.ariga.io/atlas/atlas-linux-amd64-v${version}";
        sha256 = "sha256-lLRLdtExG8Xklo+PTBjHGqJOIHhW18RX3gTqchEVQ5Q=";
    };

    dontUnpack = true;

    nativeBuildInputs = [
        autoPatchelfHook
    ];

    installPhase = ''
    runHook preInstall
    install -m755 -D $src $out/bin/atlas
    runHook postInstall
    '';

    meta = with lib; {
        # license = licenses.asl20;
        # homepage = "https://github.com/ariga/atlas";
        homepage = "https://atlasgo.io/";
        changelog = "https://github.com/ariga/atlas/releases/tag/v${version}";
        description = "A modern tool for managing database schemas";
        # maintainers = with maintainers; [ w1m0r ];
        mainProgram = "atlas";
    };
}
```
