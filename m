From: "sid115" <sid115@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/gitea: type mismatch in `services.gitea.settings.mailer.SENDMAIL_PATH`
Date: Tue, 01 Jul 2025 12:40:31 +0000
Message-ID: <421484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421484
X-GitHub-Login: sid115
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The default value of [`services.gitea.settings.mailer.SENDMAIL_PATH`](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=gitea+sendmail) can collide with the option's type `types.path` as "sendmail" is not an absolute path.

### Steps to reproduce

Enable the Gitea service in your NixOS configuration, as it will default to the else branch of the `SENDMAIL_PATH` option's default value (which is "sendmail"):
```nix
services.gitea.enable = true;
```

### Expected behaviour

The else path in the default value should be of type `types.path` or accept strings as a valid type.

### Screenshots

_No response_

### Relevant log output

```console
error:
       … while calling the 'head' builtin
         at /nix/store/h2bn031b0fj0ymv9v7bv5rcdjx58y2l9-source/lib/attrsets.nix:1534:13:
         1533|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1534|             head values
             |             ^
         1535|           else

       … while evaluating the attribute 'value'
         at /nix/store/h2bn031b0fj0ymv9v7bv5rcdjx58y2l9-source/lib/modules.nix:1086:7:
         1085|     // {
         1086|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1087|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `services.gitea.settings.mailer.SENDMAIL_PATH':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: A definition for option `services.gitea.settings.mailer.SENDMAIL_PATH' is not of type `absolute path'. Definition values:
       - In `/nix/store/h2bn031b0fj0ymv9v7bv5rcdjx58y2l9-source/nixos/modules/services/misc/gitea.nix': "sendmail"
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.11 (Xantusia), 25.11.20250621.4206c4c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/si3k775n94ax09w3cjgc5hr2vjs84v7m-source`

### Notify maintainers

@techknowlogick
@SuperSandro2000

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
GitHub: https://github.com/NixOS/nixpkgs/issues/421484
