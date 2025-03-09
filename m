From: "lukaswrz" <lukaswrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/users-groups: Assertion does not respect users.groups.<name>.members
Date: Sun, 09 Mar 2025 17:51:22 +0000
Message-ID: <388485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388485
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When assigning the `wheel` group via `users.groups.wheel.members`, the following assertion gets triggered, despite the fact that the user is part of the `wheel` group and has a password:
```
       Failed assertions:
       - Neither the root account nor any wheel user has a password or SSH authorized key.
       You must set one to prevent being locked out of your system.
       If you really want to be locked out of your system, set users.allowNoPasswordLogin = true;
       However you are most probably better off by setting users.mutableUsers = true; and
       manually running passwd root to set the root password.
```

### Steps to reproduce

Configure the user:
```nix
{
  users = {
    mutableUsers = false;
    groups.wheel.members = "myUser";
    users.myUser = {
      isNormalUser = true;
      password = "123456";
    };
  };
}
```
Then build the configuration. The assertion shown above will get triggered.

### Expected behaviour

The assertion does not get triggered as long as the user is in the wheel group.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.17, NixOS, 25.05 (Warbler), 25.05.20250307.36fd87b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/pqgpwakx0m4r75zg34954w5mwi5shg89-source`

### Notify maintainers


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
GitHub: https://github.com/NixOS/nixpkgs/issues/388485
