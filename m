From: "TotalTaxAmount" <TotalTaxAmount@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: replaceVarsWith: Have a way to ignore failed replacements
Date: Sat, 07 Jun 2025 23:01:58 +0000
Message-ID: <414865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414865
X-GitHub-Login: TotalTaxAmount
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Currently if I want to replace vars in many different files with the same replacements (what I could do with `substituteAllFiles` before) the only way I have found to do this is to iterate over every file and call `replaceVarsWith` on each file. 
Consider this Nix expression:
```
replacements = {
   foo = "var1";
   bar = "var2";
 };

replaceFile = file: pkgs.replaceVarsWith {
  src = file;
  replacements = replacements;
  name = builtins.baseNameOf file;
};

replacedFiles = map replaceFile [
  ./file1.txt
  ./file2.txt
];

final = pkgs.runCommand "final" { } ''
  mkdir -p $out
  for src in ${lib.concatStringsSep " " replacedFiles}; do
    cp -r "$src"/* $out/
  done
'';
```

If `file1.txt` contains:
```
This is foo: @foo@
```
and `file2.txt` contains:
```
This is bar: @bar@
```

Attempting to build this will fail because `file1.txt` doesn't have a replacement for `bar` and `file2.txt` doesn't have a replacement for `foo`. Maybe there is another way to do this but I couldn't find a documented way to replace multiple files like this.

### Steps to reproduce

Attempt to build the the nix expression above

### Expected behavior

An option to not fail if a file doesn't contain a replacement for a variable or a more elegant way to replace stuff in multiple files

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I guess this is kind of a feature request but this was the best template I could find.

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.14.8-cachyos, NixOS, 25.11 (Xantusia), 25.11.20250606.a4ff0e3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/wwky6rfydvg8n4jpw4psh6x0wrd6c3qk-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/414865
