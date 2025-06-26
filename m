From: "vypxl" <vypxl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services.vault-agent: Omitting template generates invalid configuration file
Date: Thu, 26 Jun 2025 11:38:31 +0000
Message-ID: <420208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420208
X-GitHub-Login: vypxl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When configuring `config.services.vault-agent.instances.<name>.settings`  and omitting the `template`, nix generates a json key `"template": null` instead of omitting it.

In vault agent configuration it is allowed to omit the template (e.g. to only manage the vault token, without filling out a template). However, if it is set to null, vault-agent fails to start.

### Steps to reproduce
```nix
services.vault-agent.instances.test =  {
  enable = true;
  settings = {
    vault.address = "<>";

    auto_auth = [
      {
        method = {
          type = "gcp";
          config = {
            type = "gce";
            role = "role";
            service_account_email = "something@example";
          };
        };

        sink = [
          {
            type = "file";
            config = {
              path = "/run/token";
            };
          }
        ];
      }
    ];
  };
};
```
### Expected behaviour

This should generate a json config without the template key present.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

I was able to solve this by copying the module and removing the template option definition from the dynamic settings object.

https://github.com/NixOS/nixpkgs/blob/5d90dda89e4d9b6cda6260e438ca1af1dbd57b8b/nixos/modules/services/security/vault-agent.nix#L62

I see here that the default is null, so omitting this option generates a json null.

To solve it properly, I'm guessing a 'compiled' config is needed, such that the template can be filtered via 'mkIf' before it is rendered to json.

### System metadata

not relevant, it's just about the json file rendering

### Notify maintainers

@emilylange
@tcheronneau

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
GitHub: https://github.com/NixOS/nixpkgs/issues/420208
