From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pub2nix.generators.linkPackageConfig does not set the languageVersion for the root package
Date: Thu, 05 Jun 2025 08:40:57 +0000
Message-ID: <414170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414170
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Each entry in a Dart `package_config.json` should have a `languageVersion`. The version is used by the analyser for various conditional behaviours (e.g. using null safety).

`pub2nix` sets the `languageVersion` for [package dependencies](https://github.com/NixOS/nixpkgs/blob/ec62ae342c340d24289735e31eb9155261cd5fe7/pkgs/build-support/dart/pub2nix/package-config.nix#L51-L70), but [`buildDartApplication` does not actually set it for the root package itself](https://github.com/NixOS/nixpkgs/blob/ec62ae342c340d24289735e31eb9155261cd5fe7/pkgs/build-support/dart/build-dart-application/generators.nix#L74).

Dart 3.7 added a new formatting style that is conditionally enabled based on the `languageVersion`. Until this point, there have been no reports of anything trying to use the root package `languageVersion`. Now, the missing value is an issue, as the new formatter can be enabled when it's not supposed to be.

`pub2nix.generators.linkPackageConfig` needs to be updated to set this value.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/414170
