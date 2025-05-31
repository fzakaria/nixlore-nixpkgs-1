From: "Chan-Siu-Man" <Chan-Siu-Man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docbook2x: SGML conversion failed due to missing `opensp` in `nativeBuildInputs`
Date: Sat, 31 May 2025 18:28:32 +0000
Message-ID: <412735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412735
X-GitHub-Login: Chan-Siu-Man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

## Situation
 
1. `docbook2x` supports SGML conversion: `docbook2man --sgml SOURCE.sgml`, which through its `sgml2xml-isotent` command calls the `osx` command from the `opensp` package.
2. This feature is broken after https://github.com/NixOS/nixpkgs/commit/a9d8e520660e47c28b80018060a0dfbd706f07d5, which sets `strictDeps = true`, hence removing `opensl` from `nativeBuildInputs`, stripping the path of `osx` in (the wrapped) `sgml2xml-isotent` command.

## Symptoms

`docbook2man --sgml SOURCE.sgml` fails, for example, in a dependent package `ibus-engines.table` (https://github.com/NixOS/nixpkgs/issues/408662).

## Diagnosis 
 
To see this, compare the `docbook2x` output at https://github.com/NixOS/nixpkgs/commit/a9d8e520660e47c28b80018060a0dfbd706f07d5 (after) versus at https://github.com/NixOS/nixpkgs/commit/b4b9c47c101749edc19efa95f28276f2fecd2bda (before): the path for `osx` (provided by the package `opensp`) is missing at https://github.com/NixOS/nixpkgs/commit/a9d8e520660e47c28b80018060a0dfbd706f07d5 (after).

#### `.sgml2xml-isoent-wrapped` at  https://github.com/NixOS/nixpkgs/commit/a9d8e520660e47c28b80018060a0dfbd706f07d5 (after): no `osx`
```
tail $(nix build nixpkgs\#docbook2x --no-link --print-out-paths --override-flake nixpkgs github:NixOS/nixpkgs/a9d8e520660e47c28b80018060a0dfbd706f07d5)/bin/.sgml2xml-isoent-wrapped
```
```
elif test -x ""; then
    exec 3>&1 4>&2;
    status=`(("" -xid -xlower -xsdata-as-pis "$@"; echo $? >&5) | sed -e "$sed_script") 5>&1 2>&4 1>&3`;
    exit $status;
else
    echo "$0: cannot find sx(sgml2xml) or osx to convert SGML to XML.  Cannot continue." 2>&1
    exit 255;
fi
```

#### `.sgml2xml-isoent-wrapped` at  https://github.com/NixOS/nixpkgs/commit/b4b9c47c101749edc19efa95f28276f2fecd2bda (before): has `osx`
```
tail $(nix build nixpkgs\#docbook2x --no-link --print-out-paths --override-flake nixpkgs github:NixOS/nixpkgs/b4b9c47c101749edc19efa95f28276f2fecd2bda)/bin/.sgml2xml-isoent-wrapped
```
```
elif test -x "/nix/store/z1ghmrhhc2lzk5bxzn3329ggd8zpqwjx-opensp-1.5.2/bin/osx"; then
    exec 3>&1 4>&2;
    status=`(("/nix/store/z1ghmrhhc2lzk5bxzn3329ggd8zpqwjx-opensp-1.5.2/bin/osx" -xid -xlower -xsdata-as-pis "$@"; echo $? >&5) | sed -e "$sed_script") 5>&1 2>&4 1>&3`;
    exit $status;
else
    echo "$0: cannot find sx(sgml2xml) or osx to convert SGML to XML.  Cannot continue." 2>&1
    exit 255;
fi
```

### Steps to reproduce

`nix build nixpkgs\#ibus-engines.table` fails, see https://github.com/NixOS/nixpkgs/issues/412215.

### Expected behaviour

`docbook2man --sgml SOURCE.sgml` should work for a valid `SOURCE.sgml`.  In particular, `ibus-engines.table` should build (https://github.com/NixOS/nixpkgs/issues/412215).

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
- _[…snipped as probably not relevant]_

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/412735
