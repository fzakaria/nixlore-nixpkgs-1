From: "straight-shoota" <straight-shoota@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wrong date in `crystal --version`
Date: Thu, 25 Apr 2024 12:09:00 +0000
Message-ID: <306765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306765
X-GitHub-Login: straight-shoota
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The crystal compiler shows a date next to the version number when running `crystal --version`.

It should usually be the date of the source version, typically the release date. When building the compiler, this date is taken from the enviornment variable `SOURCE_DATE_EPOCH` and baked into the binary.

Apprently this configuration is incorrect and points to 1980-01-01.
If no date information is available, it should be omitted (i.e. `SOURCE_DATE_EPOCH` should be unset or empty).

```console
$ nix-shell -p crystal -I nixpkgs=channel:nixos-23.11 --command "crystal --version"
Crystal 1.9.2 (1980-01-01)

LLVM: 15.0.7
Default target: x86_64-unknown-linux-gnu
```

If no date information is available, it would be better to omit it (i.e. unset `SOURCE_DATE_EPOCH` or make its value empty).
It would be better of course to include the correct release date.

Note for older versions it appears to have a different date, although still not the correct one (1.8.1 is from April 2023).
```console
$ nix-shell -p crystal -I nixpkgs=channel:nixos-23.05 --command "crystal --version"
Crystal 1.8.1 (2023-12-27)

LLVM: 15.0.7
Default target: x86_64-unknown-linux-gnu
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306765
