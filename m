From: "I-Al-Istannen" <I-Al-Istannen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jreleaser-cli: init at 1.13.1
Date: Sun, 07 Apr 2024 16:12:52 +0000
Message-ID: <301914.c2041518210@nixpkgs.nixlore.dev>
In-Reply-To: <301914@nixpkgs.nixlore.dev>
References: <301914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301914#issuecomment-2041518210
X-GitHub-Login: I-Al-Istannen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I spent way too long on this and I don't see a faithful way to package it from source. It builds with the nixpkgs gradle (and 18 GB of disk space) well enough, but the build requires a `.git` folder to be deterministic (as build times and revision are based on the latest git commit). Sadly, the `leaveDotGit` from `fetchFromGitHub` or `fetchgit` is not reproducible, so the hash changes whenever GitHub or nix makes as a change to the .git folder.

So I would still propose packaging the final jar file.

Would be this otherwise.
```nix
{ lib, stdenv, fetchFromGitHub, makeWrapper, jre, gradle, git }:
let
  version = "1.11.0";

  jarfile = stdenv.mkDerivation {
    name = "jreleaser-jarfile";
    inherit version;

    src = fetchFromGitHub {
      owner = "jreleaser";
      repo = "jreleaser";
      rev = "v${version}";
      hash = "sha256-qsFQUZ8cui1dWIRxplhR8I79q1hW8IuINTQFroBBTS4=";
      leaveDotGit = true;
    };

    nativeBuildInputs = [ gradle git ];

    buildPhase = ''
      git config --add safe.directory $src
      gradle -Prelease=true -PreproducibleBuild=true build -S
    '';

    installPhase = ''
      cp plugins/jreleaser-tool-provider/build/libs/jreleaser-tool-provider-${version}.jar "$out"
    '';

    outputHashAlgo = "sha256";
    outputHashMode = "flat";
    outputHash = "sha256-BPJbIQnwMivec5yTy3gYu1q0NaZoQgjYynzg3cHneuM=";
  };
in
stdenv.mkDerivation rec {
  pname = "jreleaser-cli";
  inherit version;

  nativeBuildInputs = [ makeWrapper ];

  dontUnpack = true;

  installPhase = ''
    mkdir -p $out/share/java/ $out/bin/
    cp ${jarfile} $out/share/java/${pname}.jar

    makeWrapper ${jre}/bin/java $out/bin/${pname} \
      --add-flags "-jar $out/share/java/${pname}.jar"
  '';

  meta = with lib; {
    homepage = "https://jreleaser.org/";
    description = "Release projects quickly and easily";
    sourceProvenance = with sourceTypes; [ binaryBytecode ];
    license = licenses.asl20;
    maintainers = with maintainers; [ i-al-istannen ];
    mainProgram = "jreleaser-cli";
  };
}
```
