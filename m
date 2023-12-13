From: "texdade" <texdade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: prometheus-client-mmap
Date: Wed, 13 Dec 2023 11:57:36 +0000
Message-ID: <273959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273959
X-GitHub-Login: texdade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Create a Gemfile with `gem 'prometheus-client-mmap'`
2. Run `bundix -l` to create Gemfile.lock and gemset.nix
3. Running `nix-shell` will result in an error: infinite recursion encountered

### Build log

  Build log```
error:
       … while calling the 'derivationStrict' builtin

         at /derivation-internal.nix:9:12:

            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'svc-hashtags-shell'
         whose name attribute is located at /nix/store/nlm3wz58fjzcbf7d9csf2czxmrvsk65k-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:348:7

       … while evaluating attribute 'buildInputs' of derivation 'svc-hashtags-shell'

         at /nix/store/nlm3wz58fjzcbf7d9csf2czxmrvsk65k-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:395:7:

          394|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          395|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          396|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

       … while evaluating derivation 'svc-hashtags'
         whose name attribute is located at /nix/store/nlm3wz58fjzcbf7d9csf2czxmrvsk65k-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:348:7

       … while evaluating attribute 'passAsFile' of derivation 'svc-hashtags'

         at /nix/store/nlm3wz58fjzcbf7d9csf2czxmrvsk65k-nixpkgs/nixpkgs/pkgs/build-support/trivial-builders/default.nix:88:7:

           87|       inherit buildCommand name;
           88|       passAsFile = [ "buildCommand" ]
             |       ^
           89|         ++ (derivationArgs.passAsFile or []);

       … while evaluating derivation 'ruby3.1.4-prometheus-client-mmap-1.0.2'
         whose name attribute is located at /nix/store/nlm3wz58fjzcbf7d9csf2czxmrvsk65k-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:348:7

       … while evaluating attribute 'postPatch' of derivation 'ruby3.1.4-prometheus-client-mmap-1.0.2'

         at /nix/store/nlm3wz58fjzcbf7d9csf2czxmrvsk65k-nixpkgs/nixpkgs/pkgs/development/ruby-modules/gem-config/default.nix:294:5:

          293|     dontBuild = false;
          294|     postPatch = let
             |     ^
          295|       getconf = if stdenv.hostPlatform.isGnu then stdenv.cc.libc else getconf;

       … from call site

         at /nix/store/nlm3wz58fjzcbf7d9csf2czxmrvsk65k-nixpkgs/nixpkgs/pkgs/development/ruby-modules/gem-config/default.nix:297:83:

          296|     in ''
          297|       substituteInPlace lib/prometheus/client/page_size.rb --replace "getconf" "${lib.getBin getconf}/bin/getconf"
             |                                                                                   ^
          298|     '';

       … while calling 'getOutput'

         at /nix/store/nlm3wz58fjzcbf7d9csf2czxmrvsk65k-nixpkgs/nixpkgs/lib/attrsets.nix:987:23:

          986|   */
          987|   getOutput = output: pkg:
             |                       ^
          988|     if ! pkg ? outputSpecified || ! pkg.outputSpecified

       error: infinite recursion encountered

       at /nix/store/nlm3wz58fjzcbf7d9csf2czxmrvsk65k-nixpkgs/nixpkgs/pkgs/development/ruby-modules/gem-config/default.nix:295:71:

          294|     postPatch = let
          295|       getconf = if stdenv.hostPlatform.isGnu then stdenv.cc.libc else getconf;
             |                                                                       ^
          296|     in ''
  ```
### Additional context

Gem builds just fine when entering a clean nix-shell (e.g. `nix-shell -p bundler libiconf`) and running bundle inside of it. The problem appears only when opening nix-shell with a shell.nix configuration.

### Notify maintainers

@yu-re-ka

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.01 MiB download, 0.11 MiB unpacked):
  /nix/store/ww2aj2qyn7mpd6pizy8ik22bdpzivf03-DarwinTools-1
  /nix/store/ngbvqkdnz9yaxmf9qc1lpyr05ya9g1k4-nix-info
copying path '/nix/store/ww2aj2qyn7mpd6pizy8ik22bdpzivf03-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/ngbvqkdnz9yaxmf9qc1lpyr05ya9g1k4-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.1.0, macOS 14.1.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.19.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273959
