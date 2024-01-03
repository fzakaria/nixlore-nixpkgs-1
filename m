From: "hariroshan" <hariroshan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Parcel fails to build on NixOS 23.11 channel
Date: Wed, 03 Jan 2024 10:40:21 +0000
Message-ID: <278462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278462
X-GitHub-Login: hariroshan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I run the parcel cli, I get this error.
```sh
Error: Got unexpected undefined
    at nullthrows (/nix/store/fjzb8khvq7qa7dhvwrp8j8vzf81gmjdg-parcel-2.10.2/lib/node_modules/parcel/node_modules/nullthrows/nullthrows.js:7:15)
    at Object.<anonymous> (/nix/store/fjzb8khvq7qa7dhvwrp8j8vzf81gmjdg-parcel-2.10.2/lib/node_modules/parcel/node_modules/@parcel/node-resolver-core/lib/builtins.js:67:38)
    at Module._compile (node:internal/modules/cjs/loader:1256:14)
    at Module._extensions..js (node:internal/modules/cjs/loader:1310:10)
    at Module.load (node:internal/modules/cjs/loader:1119:32)
    at Module._load (node:internal/modules/cjs/loader:960:12)
    at Module.require (node:internal/modules/cjs/loader:1143:19)
    at require (node:internal/modules/cjs/helpers:119:18)
    at Object.<anonymous> (/nix/store/fjzb8khvq7qa7dhvwrp8j8vzf81gmjdg-parcel-2.10.2/lib/node_modules/parcel/node_modules/@parcel/node-resolver-core/lib/Wrapper.js:21:41)
    at Module._compile (node:internal/modules/cjs/loader:1256:14) {
  framesToPop: 1
}
```
### Steps To Reproduce

Steps to reproduce the behavior:

Using the nixos-23.11 hash from status.nixos.com
```sh
$ nix-shell -p 'nodePackages.parcel' -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/32f63574c85fbc80e4ba1fbb932cde9619bad25e.tar.gz

$ parcel --version
2.10.2

$ parcel serve # doesn't matter whether it is build or serve

Error: Got unexpected undefined
    at nullthrows (/nix/store/fjzb8khvq7qa7dhvwrp8j8vzf81gmjdg-parcel-2.10.2/lib/node_modules/parcel/node_modules/nullthrows/nullthrows.js:7:15)
    at Object.<anonymous> (/nix/store/fjzb8khvq7qa7dhvwrp8j8vzf81gmjdg-parcel-2.10.2/lib/node_modules/parcel/node_modules/@parcel/node-resolver-core/lib/builtins.js:67:38)
    at Module._compile (node:internal/modules/cjs/loader:1256:14)
    at Module._extensions..js (node:internal/modules/cjs/loader:1310:10)
    at Module.load (node:internal/modules/cjs/loader:1119:32)
    at Module._load (node:internal/modules/cjs/loader:960:12)
    at Module.require (node:internal/modules/cjs/loader:1143:19)
    at require (node:internal/modules/cjs/helpers:119:18)
    at Object.<anonymous> (/nix/store/fjzb8khvq7qa7dhvwrp8j8vzf81gmjdg-parcel-2.10.2/lib/node_modules/parcel/node_modules/@parcel/node-resolver-core/lib/Wrapper.js:21:41)
    at Module._compile (node:internal/modules/cjs/loader:1256:14) {
  framesToPop: 1
}
```
### Expected behavior
Able to successfully build the HTML or serve

### Metadata
```console 
$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/a2mfyh90szmc055ivfnv182b5a4naq90-nix-info
copying path '/nix/store/a2mfyh90szmc055ivfnv182b5a4naq90-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-169-generic, Ubuntu, 20.04.5 LTS (Focal Fossa), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.1`
 - channels(root): `"nixpkgs-22.05"`
 - nixpkgs: `/nix/store/nkhjmzkf9hky9h34yrfy0cgyd9pbh03v-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/278462
