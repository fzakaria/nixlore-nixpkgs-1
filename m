From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: New Darwin SDK pattern migration
Date: Thu, 07 Nov 2024 06:09:17 +0000
Message-ID: <354146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354146
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As introduced in https://github.com/NixOS/nixpkgs/pull/346043 and explained fully in https://discourse.nixos.org/t/the-darwin-sdks-have-been-updated/55295, nixpkgs has a new way of handling the Darwin SDK.

As a TL;DR:

> - Instead of providing separate SDK frameworks and libraries, they are bundled together in an SDK that can be used with xcrun and the xcbuild package.
> - The SDK includes everything you need to build applications. It also propagates certain packages automatically (libiconv, libresolv, and libsbuf). It is no longer necessary to include these conditionally on Darwin.
> - The stdenv provides a default SDK (the unversioned apple-sdk package). A different SDK can be used to change the SDK in use by adding it to your buildInputs (see the stdenv documentation for more details).

Some examples of the migration are:

- Removing the following from packages when using the default (unversioned) SDK, as it is now in the Darwin stdenv

```nix
{
  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
    darwin.apple_sdk.frameworks.Security
  ];
}
```

- Moving versioned SDK frameworks and libraries to the `apple-sdk_${version}` pattern

```nix
{
  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
    darwin.apple_sdk_11_0.frameworks.Security
  ];
}
```

```nix
{
  buildInputs = lib.optional stdenv.hostPlatform.isDarwin apple-sdk_11;
}
```

- Removing usages of `overrideSDK` and `darwin.apple_sdk_11_0.callPackage`

### Steps to reproduce

You can `grep` for usages of the SDK and it's components tree-wide:

For example, to find files using it in `pkgs/by-name`:

```console
$ grep -Rl 'darwin.apple_sdk' pkgs/by-name
```

You may also want to search for specific components, i.e.:

```console
$ grep -Rl 'Security' pkgs/tools/audio
```

## Technical details

Some caution should be taken during the migration:

- ~~The new pattern may cause [build issues](https://discourse.nixos.org/t/the-darwin-sdks-have-been-updated/55295#known-issues-5)~~ It will actually fix some issues! See https://github.com/NixOS/nixpkgs/issues/354146#issuecomment-2471118527
- It *will* cause rebuilds for Darwin
  - This means the migration should be limited to "leaf" packages (packages without packages that depend on it), or changes that will already cause rebuilds like updating
- [Breaking changes](https://discourse.nixos.org/t/the-darwin-sdks-have-been-updated/55295#breaking-changes-10) must be accounted for

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354146
