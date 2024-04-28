From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMavenPackage: use nativeBuildInputs in .fetchedMavenDeps as well
Date: Sun, 28 Apr 2024 08:54:55 +0000
Message-ID: <304497.c2081398308@nixpkgs.nixlore.dev>
In-Reply-To: <304497@nixpkgs.nixlore.dev>
References: <304497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304497#issuecomment-2081398308
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In general, I think that when an FOD builder is implemented in Nixpkgs, we should be able to be confident enough that it is not sensitive to such changes in nativeBuildInputs, i.e that it is deterministic.

That will often be true, but is not guaranteed: the `nativeBuildInputs` could have had a change in behavior that leads to a different output, and that would go unnoticed for a FOD. I suspect you're already aware, I don't intend to be pedantic, but for completeness an example:
```
{ pkgs ? import <nixpkgs> {} }:

let
  myBuildInput = pkgs.writeScriptBin "myNativeBuildInput" ''
    echo 'something something';
  '';
in
pkgs.stdenv.mkDerivation {
  pname = "fod-demo";
  version = "0.0.1";

  nativeBuildInputs = [ myBuildInput ];

  dontUnpack = true;

  installPhase = ''
    runHook preInstall

    mkdir -p $out
    myNativeBuildInput > $out/foo

    runHook postInstall
  '';

  outputHashMode = "recursive";
  outputHash = "sha256-eH+msMfBpAP20n0wytxsitbkihmJ+hRIgknWlhfGQqo=";
}
```
If you build this, and then change the implementation of `myBuildInput`, it's easy to miss that you also need to update the output hash.

> I think that buildMavenPackage is somewhat sensitive to certain changes I can't yet put my finger on

I agree it can likely be sensitive to things like changes on Maven Central.

> Hence I feel confident in merging this.

Great, thanks for the improvement!
