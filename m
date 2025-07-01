From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/invidious: service won't start with missing postgresql.target
Date: Tue, 01 Jul 2025 16:57:37 +0000
Message-ID: <421554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421554
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

The `invidious.service` is failing to start with a message: `Failed to start invidious.service: Unit postgresql.target not found.` after an update.

### Steps to reproduce

Postgresql package: `postgresql_14` (14.18) from nixpkgs stable 25.05.
My invidious module:
```nix
{ inputs, pkgs-master, ... }:
{
  disabledModules = [ "services/web-apps/invidious.nix" ];
  imports = [ "${inputs.nixpkgs-master}/nixos/modules/services/web-apps/invidious.nix" ];

  services.invidious = {
    address = "::1";
    database.createLocally = true;
    domain = "<redacted>";
    enable = true;
    nginx.enable = false;
    package = pkgs-master.invidious;
    port = 3001;
    settings = {
      admins = [ "root" ];
      captcha_enabled = false;
      check_tables = true;
      external_port = 443;
      https_only = true;
      registration_enabled = false;
    };
  };
}
```
### Expected behaviour

Service loads.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.05 (Warbler), 25.05.20250625.7284e2d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/rf07lvgmjakj2mnwbd99n2bdd76sjvps-source`

### Notify maintainers

@999eagle @GaetanLepage @sbruder @pbsds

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
GitHub: https://github.com/NixOS/nixpkgs/issues/421554
