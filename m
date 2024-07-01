From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ethr
Date: Mon, 01 Jul 2024 21:27:12 +0000
Message-ID: <323873.c2201102806@nixpkgs.nixlore.dev>
In-Reply-To: <323873@nixpkgs.nixlore.dev>
References: <323873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323873#issuecomment-2201102806
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@felbinger The compilation from source requires network as the code seems to be fetching dependencies from remote github repositories. Although, in the release page there is a pre-compiled binary for linux and osx. I tried to package it and patch the binary with the needed libraries and I tested its functionalities. Everything worked fine so far. 
Here is the derivation if you want to test it yourself or create a pull request to add it to `nixpkgs`:
```nix
{ lib
, stdenv
, fetchzip
, autoPatchelfHook
}:

let
  pname = "ethr";
  version = "1.0.0";

  src = fetchzip {
    x86_64-darwin = {
      url = "https://github.com/microsoft/${pname}/releases/download/v${version}/ethr_osx.zip";
      hash = "sha256-YNey8V1C09IflxzS3HSEIF/v8CZvbwVixYg8ShQbB6k=";
    };
    x86_64-linux = {
      url = "https://github.com/microsoft/${pname}/releases/download/v${version}/ethr_linux.zip";
      hash = "sha256-2qYEZmym9EZ8lz0+XZA1BhlomDwFzUL7I8f21KQK/gA=";
    };
  }.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");

  meta = with lib; {
    description = "Ethr is a Comprehensive Network Measurement Tool for TCP, UDP & ICMP.";
    homepage = "https://github.com/microsoft/ethr";
    changelog = "https://github.com/microsoft/ethr/releases/tag/${src.rev}";
    license = licenses.mit;
    maintainers = with maintainers; [ ByteSudoer ];
    mainProgram = "ethr";
  };
in
stdenv.mkDerivation {
  inherit pname version src meta;


  nativeBuildInputs = [
    autoPatchelfHook
  ];

  buildInputs = [
    stdenv.cc.cc
  ];

  installPhase = ''
    runHook preInstall
      mkdir -p $out/bin
      cp ethr $out/bin
    runHook postInstall
  '';
}
```
