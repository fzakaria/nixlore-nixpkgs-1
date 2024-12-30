From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib.mkRenamedOptionModule: does not handle `mkForce` priority
Date: Mon, 30 Dec 2024 21:15:31 +0000
Message-ID: <369491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369491
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Evaluating a module containing renamed options (using `lib.mkRenamedOptionModule`) set by their old name with `mkForce` priority, results in the following error:
```
error: A definition for option `bar.enable' is not of type `boolean'. Definition values:
       - In `<unknown-file>':
           {
             _type = "override";
             content = true;
             priority = 50;
           }
```
## Steps To Reproduce

Evaluate the following:
```nix
with (import <nixpkgs> {}).lib;
evalModules {
  modules = [{
    imports = [
      (mkRenamedOptionModule [ "foo" ] [ "bar" ])
    ];

    options.bar.enable = mkEnableOption "bar";

    config.foo.enable = mkForce true;
  }];
}
```
Try again without `mkForce`

## Expected behavior

Successful evaluation, with or without `mkForce`.

## Additional context

Encountered by a user following #369391.

## Notify maintainers

@infinisil @roberth

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369491
