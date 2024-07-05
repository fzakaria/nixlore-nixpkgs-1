From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib.doRename crashes on nested options with priorities
Date: Fri, 05 Jul 2024 12:16:59 +0000
Message-ID: <324802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324802
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If `old.foo` is defined with priority (mkDefault in this example) and then `old` is renamed to `new`, evaluation crashes with a misleading type error:
```
 error: A definition for option `new.foo' is not of type `signed integer'. Definition values:
       - In [...]:
           {
             _type = "override";
             content = 1234;
             priority = 1000;
           }
```
-> It seems that the mkDefault statement was not evaluated and instead interpreted as a value.

### Steps To Reproduce

see test added by https://github.com/NixOS/nixpkgs/pull/324798

### Expected behavior
No crash

### Notify maintainers

@infinisil @roberth

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/324802
