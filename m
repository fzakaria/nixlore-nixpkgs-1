From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `pnpmInstallHook`?
Date: Thu, 11 Dec 2025 12:21:45 +0000
Message-ID: <317927.c3641670482@nixpkgs.nixlore.dev>
In-Reply-To: <317927@nixpkgs.nixlore.dev>
References: <317927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317927#issuecomment-3641670482
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the best would be to have lower level `pnpmConfigHook` and `fetchPnpmDeps` hooks and functions (as in https://github.com/NixOS/nixpkgs/pull/469437) and later we can add/split `pnpmBuildHook` and `pnpmInstallHook`.
And have a higher level `buildPnpmPackage` that uses the previous hooks and removes the boilerplate.

Some examples to illustrate how would these actually look like, and also setting a custom nodejs and pnpm version, the latter is very common:

current usage of `pnpm.fetchDeps`
```nix
stdenv.mkDerivation (finalAttrs: {
  pname = /* ... */;
  version = /* ... */;
  src = /* ... */;

  nativeBuildInputs = [
    nodejs_20
    pnpm_9.configHook
  ];

  pnpmDeps = pnpm_9.fetchDeps {
    inherit (finalAttrs) pname version src;
    fetcherVersion = 2;
    hash = "sha256-...";
  };
)}
```
after the #469437 refactor
```nix
let
  pnpm = pnpm_9;
in
stdenv.mkDerivation (finalAttrs: {
  pname = /* ... */;
  version = /* ... */;
  src = /* ... */;

  nativeBuildInputs = [
    nodejs_20
    (pnpmConfigHook.override { inherit pnpm; })
    # if we split the config hook, same goes for pnpmBuildHook, etc...
  ];

  pnpmDeps = pnpm_9.fetchDeps {
    inherit (finalAttrs) pname version src;
    inherit pnpm;
    fetcherVersion = 2;
    hash = "sha256-...";
  };
)}
```
with `buildPnpmPackage`
```nix
buildPnpmPackage (finalAttrs: {
  pname = /* ... */;
  version = /* ... */;
  src = /* ... */;

  pnpm = pnpm_9;

  nodejs = nodejs_20; # could also go into just nativeBuildInputs as before
  
  pnpmDepsHash = "sha256-...";
)}
```
cc @Scrumplex
