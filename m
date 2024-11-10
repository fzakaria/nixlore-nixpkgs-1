From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: twig-language-server
Date: Sun, 10 Nov 2024 15:27:04 +0000
Message-ID: <354492.c2466777123@nixpkgs.nixlore.dev>
In-Reply-To: <354492@nixpkgs.nixlore.dev>
References: <354492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354492#issuecomment-2466777123
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built a derivation of it, could you test and see if it works
```nix
{
  lib,
  fetchFromGitHub,
  buildNpmPackage,
}:

buildNpmPackage rec {
  pname = "twig-language-server";
  version = "0.5.1";

  src = fetchFromGitHub {
    owner = "kaermorchen";
    repo = pname;
    rev = "refs/tags/v${version}";
    hash = "sha256-bW0siZudzqk/4XgVH6nNCOrpJ6WHTCZoHJC+aXnE5mM=";
  };

  npmDepsHash = "sha256-zbMjfdIXQf6oz6em0vkyvroijCb2MUioZjvZjkbuKc8=";

  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin
    mkdir -p $out/node_modules
    mkdir -p $out/packages
    chmod +x $out/bin
    chmod +x $out/node_modules

    cp -R ./node_modules/twig-language-server $out/bin
    cp -R ./packages $out/
    cp -R ./node_modules/* $out/node_modules
    runHook postInstall
  '';

}
```
