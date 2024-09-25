From: "stanleyj-edsn" <stanleyj-edsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: linkml
Date: Wed, 25 Sep 2024 11:06:14 +0000
Message-ID: <344416.c2373772291@nixpkgs.nixlore.dev>
In-Reply-To: <344416@nixpkgs.nixlore.dev>
References: <344416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344416#issuecomment-2373772291
X-GitHub-Login: stanleyj-edsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have it running locally using poetry2nix, adding my default.nix it for inspiration:

```nix
let
  sources = import ./nix/sources.nix; # niv managed
  pkgs = import sources.nixpkgs { };
  poetry2nix = import sources.poetry2nix { inherit pkgs; };

  version = "1.8.3";
  src = pkgs.fetchFromGitHub {
    owner = "linkml";
    repo = "linkml";
    rev = "v${version}";
    hash = "sha256-k8jp/E2BcK3Mr1e4MAyQkJ2Udy4tveBuBzvfWh1jIyY=";
  };

  pypkgs-build-requirements = {
    hbreader = [ "setuptools" "pbr" ];
    jsonasobj2 = [ "setuptools" "pbr" ];
    jsonasobj = [ "setuptools" ];
    json-flattener = [ "setuptools" ];
    pyjsg = [ "setuptools" ];
    shexjsg = [ "setuptools" ];
    cfgraph = [ "setuptools" ];
    owlrl = [ "setuptools" ];
    rdflib-jsonld = [ "setuptools" ];
    rdflib-shim = [ "setuptools" "pbr" ];
    sparqlwrapper = [ "setuptools" ];
    pyshexc = [ "setuptools" ];
    pytrie = [ "setuptools" ];
    prefixcommons = [ "setuptools" "poetry-core" ];
    pytest-logging = [ "setuptools" ];
    sparqlslurper = [ "setuptools" ];
    curies = [ "setuptools" ];
    pyshex = [ "setuptools" ];
    prefixmaps = [ "poetry-dynamic-versioning" "poetry-core" ];
    pyshacl = [ "poetry-core" ];
    linkml-runtime = [ "poetry-dynamic-versioning" "poetry-core" ];
    linkml-dataops = [ "setuptools" ];
  };
  p2n-overrides = poetry2nix.defaultPoetryOverrides.extend (final: prev:
    builtins.mapAttrs (package: build-requirements:
      (builtins.getAttr package prev).overridePythonAttrs (old: {
        buildInputs = (old.buildInputs or [ ]) ++ (builtins.map (pkg:
          if builtins.isString pkg then builtins.getAttr pkg prev else pkg)
          build-requirements);
      })) pypkgs-build-requirements);

in poetry2nix.mkPoetryApplication {
  projectDir = src;
  overrides = p2n-overrides;
}


```
