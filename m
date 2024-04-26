From: "HannesGitH" <HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flutter: fetching dependencies via `dart pub get` results in TLS error if run in sandbox
Date: Fri, 26 Apr 2024 17:19:46 +0000
Message-ID: <307017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307017
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Inside a flake sandbox, with access to the internet, i.e. a fixed-output derivation, having `cacert` as a build dependeny doesnt suffice, as `dart pub get` still results in a TLS error.

`flutter doctor` fails the network with
```log
✗ A cryptographic error occurred while checking "https://pub.dev/": Handshake error in client
    You may be experiencing a man-in-the-middle attack, your network may be compromised, or you may have malware installed on your computer.
```
and `dart pub get -vv` with
```log
Got TLS error trying to find package intl at https://pub.dev.
```
which is caused by
```log
Wrapped exception: HandshakeException: Handshake error in client 
(OS Error: CERTIFICATE_VERIFY_FAILED: unable to get local issuer certificate(handshake.cc:393))
```
as wget is working it seems like dart is looking for certificates in the wrong places, not provided by cacert?

### Steps To Reproduce
Steps to reproduce the behavior:
1. have a flake with following fixed-output derivation package (inside packages):
```nix
default = pkgs.stdenv.mkDerivation {
            name = "fetchDeps";
            buildInputs = with pkgs; [ wget cacert git flutter ];
            src = frontend-dir;
            buildPhase = ''
              export HOME=$(mktemp -d)
              chmod -R 777 $HOME
              export DART_VM_OPTIONS="--root-certs-file=/etc/ssl/certs/ca-certificates.crt"
              wget https://nixos.org/manual/ # just to check, internet and access to https works
              flutter doctor
              dart pub get --enforce-lockfile -vv
            '';
            installPhase = ''
              mkdir -p $out
              cp -r $HOME/.pub-cache $out/.pub-cache
            '';
            outputHashAlgo = "sha256";
            outputHashMode = "recursive";
            outputHash = pkgs.lib.fakeHash; #only used that the derivation has internet
          };
```
2. `nix build`
3. ...

### Expected behavior
The command should run similarly as to when I type `dart pub get` inside `nix develop`, i.e. fetch the dependencies and add them to .pub-cache

### Additional context
I have posted a closely related question in the [nixos discourse](https://discourse.nixos.org/t/reproducable-flutter-app-with-flake/44156)

### Notify maintainers

@babariviere @ericdallo @FlafyDev @hacker1024

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.25, NixOS, 24.05 (Uakari), 24.05.20240408.4cba8b5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11"`
 - nixpkgs: `/nix/store/450afzqlzzgw6wnyc3dwysf3i5yxyqkr-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/307017
