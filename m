From: "dominicegginton" <dominicegginton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetch-npm-deps should support different authorization schemes
Date: Thu, 17 Apr 2025 19:00:53 +0000
Message-ID: <326603.c2813791006@nixpkgs.nixlore.dev>
In-Reply-To: <326603@nixpkgs.nixlore.dev>
References: <326603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326603#issuecomment-2813791006
X-GitHub-Login: dominicegginton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally figured a solution to this - see: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md#importnpmlock-javascript-buildnpmpackage-importnpmlock for use of `buildNpmPackage` and `importNpmLock`. This allows me to override the nix fetcher for any given JS dep in the package lock.

E.G:

**Scenario** — I have a package named `@foo/bar` that is hosted in a private npm package repo and requires me to generate a base64 encoded personal access token with the correctly scoped permissions for use as the npm's repos password. This is normally set in the _.npmrc_ configuration.

**Solution** -
``` nix
{ pkgs ? import <nixpkgs>, base64EncodedPAT ? null }:

assset base64EncodedPAT != null;

let
  packageJson = lib.importJSON ./package.json;
in

pkgs.buildNpmPackage rec {
  pname = packageJson.name;
  version = packageJson.version;
  src = ./.;
  npmConfigHook = pkgs.importNpmLock.npmConfigHook;
  npmDeps = pkgs.importNpmLock {
    npmRoot = src;
    fetcherOpts = {
      "node_modules/@foo/bar" = {
        curlOptsList = [
          "--header"
          "Authorization: Basic ${base64EncodedPAT}"
          "--header"
          "Accept: application/json"
          "--header"
          "Content-Type: application/json"
        ];
      };
    };
  };
}
```
