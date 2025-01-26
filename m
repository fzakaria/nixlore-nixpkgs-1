From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/kerberos_server: bad default for settings.realms.<name>.acl.*.target when used with Heimdal
Date: Sun, 26 Jan 2025 18:13:40 +0000
Message-ID: <377058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377058
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

The default settings for the kerberos server module generate a non working ACL file when using Heimdal.

```
{
  services.kerberos_server.settings.realms."H.KFE.PT".acl = [
    {
      access = "all";
      principal = "saiko/admin@H.KFE.PT";
    }
  ];
}
```

This generates an ACL file containing

```
saiko/admin@H.KFE.PT    all     *
```

which does not allow access to the principal.

You can set target = ""; inside the acl attr to remove the "*" from the file (the pattern is optional) which makes it work.

The kadmind(8) makes it sound like it should work:

> Principals are always allowed to change their own password and list their own principal.  Apart from that, doing any operation requires permission explicitly added in the ACL file _/var/heimdal/kadmind.acl_.  The format of this file is:
> 
> _principal_ _rights_ [_principal-pattern_]
> 
> Where rights is any (comma separated) combination of:
> […]
> 
> And the optional _principal-pattern_ restricts the rights to operations on principals that match the glob-style pattern.

No clue why it does not.

### Steps to reproduce

1. Set up heimdal kdc
2. Create principal listed in ACL
3. Try to use it with kadmin (e.g. "kadmin -p saiko/admin get '*'")
4. Operation fails, "Operation requires `get' privilege"

My reference config including the workaround: https://git.dblsaiko.net/systems/tree/configurations/vineta/kerberos.nix?id=96341598459da4a6c6dfc5fee91042d95f25901a

### Expected behaviour

kadmin ACL works out of the box without requiring target = ""

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.72, NixOS, 24.11 (Vicuna), 24.11.20250124.3aa1de9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`


### Notify maintainers

@2xsaiko @h7x4 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/377058
