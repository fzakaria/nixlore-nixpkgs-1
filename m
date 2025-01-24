From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: customSourceBuilders: does not follow the path option of Git dependencies
Date: Fri, 24 Jan 2025 20:40:05 +0000
Message-ID: <376489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376489
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

In many applications, `customSourceBuilders` is used to patch the source code of dependencies. Common patches are centralized under the directory:  
`pkgs/development/compilers/dart/package-source-builders`. 

Typically, developers use dependencies from [pub.dev](https://pub.dev). However, sometimes dependencies are sourced from Git repositories instead. For example:

- In **butterfly 2.2.3**, the `printing` dependency is sourced from [pub.dev](https://pub.dev):
    ```json
    "printing": {
      "dependency": "direct main",
      "description": {
        "name": "printing",
        "sha256": "b535d177fc6e8f8908e19b0ff5c1d4a87e3c4d0bf675e05aa2562af1b7853906",
        "url": "https://pub.dev"
      },
      "source": "hosted",
      "version": "5.13.4"
    }
    ```

- In **butterfly 2.2.4**, the `printing` dependency is sourced from a Git repository:
    ```json
    "printing": {
      "dependency": "direct main",
      "description": {
        "path": "printing",
        "ref": "4147fe72fcba3b271da02971171ff1ef71f3a7f7",
        "resolved-ref": "4147fe72fcba3b271da02971171ff1ef71f3a7f7",
        "url": "https://github.com/CodeDoctorDE/dart_pdf.git"
      },
      "source": "git",
      "version": "5.14.0"
    }
    ```

Both versions of `printing` are slightly different but should not impact the patches stored in `pkgs/development/compilers/dart/package-source-builders`.

For Git dependencies, `customSourceBuilders` does not correctly set the `sourceRoot` based on `description.path`. Specifically, it does not automatically set `sourceRoot` to `"printing"`, even though `"path": "printing"` is provided in the dependency's description.

### Steps to reproduce

1. Use `customSourceBuilders` with a Git dependency for `printing` similar to the example provided above.
2. Observe that `sourceRoot` is not automatically set to `"printing"` as expected.

### Expected behaviour

`customSourceBuilders` should correctly handle Git dependencies and set `sourceRoot` based on the `description.path` field when it is present. Ensure that `customSourceBuilders` properly parses the `description.path` field for Git dependencies and sets the `sourceRoot` accordingly.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.0, NixOS, 25.05 (Warbler), 25.05.20250123.010f694`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.4`
 - nixpkgs: `/nix/store/j3ilwzlwq9qs1bvdzsyxxahx79jydb70-source`

### Notify maintainers

@NixOS/flutter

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
GitHub: https://github.com/NixOS/nixpkgs/issues/376489
