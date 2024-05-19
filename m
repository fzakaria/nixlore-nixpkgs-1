From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: repology
Date: Sun, 19 May 2024 08:54:52 +0000
Message-ID: <312744.c2119158261@nixpkgs.nixlore.dev>
In-Reply-To: <312744@nixpkgs.nixlore.dev>
References: <312744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312744#issuecomment-2119158261
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created a basic flake for repology for dev testing, could probably be of help while creating a package in nixpkgs

```nix
{
  description = "Build Repology with nix";

  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  inputs.flake-utils.url = "github:numtide/flake-utils";
  inputs.repology-webapp = {
    url = "github:repology/repology-webapp";
    flake = false;
  };
  inputs.repology-updater = {
    url = "github:repology/repology-updater";
    flake = false;
  };
  inputs.repology-rules = {
    url = "github:repology/repology-rules";
    flake = false;
  };
  inputs.repology-linkchecker = {
    url = "github:repology/repology-linkchecker";
    flake = false;
  };

  outputs = { self, nixpkgs, flake-utils, repology-rules, repology-updater, repology-webapp, repology-linkchecker }:
    flake-utils.lib.eachDefaultSystem (system:
      let

        pkgs = import nixpkgs { inherit system; };
      in rec {
        packages = flake-utils.lib.flattenTree {
          update = pkgs.stdenv.mkDerivation {
            pname = "repology-updater";
            version = "unstable-2023-12-11";

            src = repology-updater;

            propagatedBuildInputs = with pkgs; [
              (python3.withPackages
                (python3Packages: with python3Packages; [
                  jinja2
                  libversion
                  psycopg2
                  pyyaml
                  xxhash
                  pydantic
                  jsonslicer
                  lxml
                  protobuf
                  pyparsing
                  requests
                  rpm
                  rubymarshal
                  tomli
                  yarl
                  zstandard
                  brotli
                ])
              )
              git
              subversion
              rsync
            ];
            dontUnpack = true;
            installPhase = ''
              runHook preInstall

              mkdir -p $out/
              cp -r $src/* $out/
              cp $out/repology.conf.default $out/repology.conf
              substituteInPlace $out/repology.conf \
                --replace "repos.d" "$out/repos.d" \
                --replace "sql.d" "$out/sql.d" \
                --replace "rules.d" "${repology-rules}" \
                --replace "repology.org" "test.local" \
                --replace "_state" "/home/jopejoe1/dev/repology/_state" \
                --replace "_parsed" "/home/jopejoe1/dev/repology/_parsed" \
                --replace "production" "nix" \
                --replace "None" "'/home/jopejoe1/.cache/repology/'"

              runHook postInstall
            '';
          };
          web = pkgs.stdenv.mkDerivation {
            pname = "repology-webapp";
            version = "unstable-2023-12-11";

            src = "${repology-webapp}";

            propagatedBuildInputs = with pkgs; [
              (python3.withPackages
                (python3Packages: with python3Packages; [
                  flask
                  libversion
                  pillow
                  psycopg2
                ])
              )
            ];
            dontUnpack = true;
            installPhase = ''
              runHook preInstall

              mkdir -p $out/
              cp -r $src/* $out/
              cp $out/repology.conf.default $out/repology.conf
              substituteInPlace $out/repology.conf \
                --replace "sql.d" "$out/sql.d" \
                --replace "#SECRET_KEY = ${"''"}" "SECRET_KEY = '192b9bdd22ba9ed4d12e236c43afcb9a393ec15f71bbf5dc987d54727823bcbf'" \
                --replace "https://repology.org" "http://127.0.0.1:5000"

              runHook postInstall
            '';
          };
        };
        defaultPackage = packages.update;
        apps = {
          update = flake-utils.lib.mkApp {
            drv = packages.update;
            exePath = "/repology-update.py";
          };
          web = flake-utils.lib.mkApp {
            drv = packages.web;
            exePath = "/repology-app.py";
          };
        };
        defaultApp = apps.update;
      });
}

```
