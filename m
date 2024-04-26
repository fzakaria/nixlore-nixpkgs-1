From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter: fetching dependencies via `dart pub get` results in TLS error if run in sandbox
Date: Fri, 26 Apr 2024 19:36:05 +0000
Message-ID: <307017.c2080012197@nixpkgs.nixlore.dev>
In-Reply-To: <307017@nixpkgs.nixlore.dev>
References: <307017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307017#issuecomment-2080012197
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use `buildFlutterApplication` and `buildDartApplication` to build Flutter and Dart apps in derivations: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/dart.section.md. `buildFlutterApplication` only supports Linux and Web currently.

As for running `dart pub get` in a derivation, this is how it's currently done:

```bash
 dart --root-certs-file=${cacert}/etc/ssl/certs/ca-bundle.crt pub get -v
 ```

for how to do it with flutter: https://github.com/NixOS/nixpkgs/blob/6d1c562d34b80f81165430c0e6c4c66c02c1d69d/pkgs/build-support/flutter/default.nix#L29-L51

Though I'd recommend to just use `buildFlutterApplication` or `buildDartApplication` rather than making your own derivation.
