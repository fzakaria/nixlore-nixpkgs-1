From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make the Logseq package accept command line arguments
Date: Wed, 31 Jan 2024 00:58:10 +0000
Message-ID: <284578.c1918171691@nixpkgs.nixlore.dev>
In-Reply-To: <284578@nixpkgs.nixlore.dev>
References: <284578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284578#issuecomment-1918171691
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it makes sense to add something like this to every package. You can simply use
```
pkgs.stdenv.mkDerivation {
  inherit (logseq) pname version meta;
  dontUnpack = true;
  dontBuild = true;
  nativeBuildInputs = [ pkgs.makeWrapper ];
  installPhase = ''
    mkdir -p $out/bin
    makeWrapper ${lib.getExe pkgs.logseq} $out/bin/logseq \
      --add-flags ${lib.escapeShellArg "--enable-features=UseOzonePlatform"}
  '';
}
```
in your configuration.nix
