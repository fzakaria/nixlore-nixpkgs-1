From: "Sk7Str1p3" <Sk7Str1p3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tmpfiles: escape errors
Date: Wed, 16 Apr 2025 19:50:38 +0000
Message-ID: <399306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399306
X-GitHub-Login: Sk7Str1p3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When module generate tmpfiles argument, it replaces `\n` with `\xa` which makes unescape to fail

### Steps to reproduce

1. use config like this:
```Nix
systemd.tmpfiles = {
    settings = {
      "foo" = {
        "/var/lib/foo/bar" = {
          f = {
            argument = lib.generators.toINI { } {
              Foo = {
                Bar = "Baz";
                Baz = "Foo";
              };
            };
          };
        };
        "/var/lib/foo/Baz" = {
          f = {
            argument = ''[Foo]\nBar=Baz\nBaz=Foo'';
          };
        };
      };
    };
  };
```
2. rebuild system
3. check systemd-tmpfiles-(re)setup.service status
4. find errors
  `Failed to unescape parameter to write:`
   and
   `Failed to substitute specifiers in argument: Invalid argument`

### Expected behaviour

Generate multiline file

### Screenshots

### Relevant log output

```console
Apr 15 18:21:50 pcnix systemd[1]: Starting Re-setup tmpfiles on a system that is already running....
Apr 15 18:21:50 pcnix systemd-tmpfiles[10907]: Failed to unescape parameter to write: [Foo]\xaBar=Baz\xaBaz=Foo
Apr 15 18:21:50 pcnix systemd-tmpfiles[10907]: /etc/tmpfiles.d/foo.conf:1: Failed to substitute specifiers in argument: Invalid argument
Apr 15 18:21:50 pcnix systemd-tmpfiles[10907]: Failed to unescape parameter to write: [Foo]\xaBar=Baz\xaBaz=Foo
Apr 15 18:21:50 pcnix systemd-tmpfiles[10907]: /etc/tmpfiles.d/foo.conf:2: Failed to substitute specifiers in argument: Invalid argument
Apr 15 18:21:50 pcnix systemd[1]: Finished Re-setup tmpfiles on a system that is already running..
```

### Additional context

- `systemd-escape -u` is able to unescape generated argument

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.23, NixOS, 25.05 (Warbler), 25.05.20250412.2631b0b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - nixpkgs: `/nix/store/5ds20jm3x2s4z7wn3581r6lc9ybmh45b-source`

### Notify maintainers
 
@illdefined 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/399306
