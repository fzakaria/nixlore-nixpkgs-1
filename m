From: "Al2Klimov" <Al2Klimov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/icingaweb2: icingacli misses class ipl\I18n\GettextTranslator
Date: Mon, 10 Feb 2025 10:54:50 +0000
Message-ID: <380864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380864
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

```
# /nix/store/lznpzq2yxqjiaaksrlxw267xr469sh1h-icingaweb2-2.12.2/bin/icingacli setup config directory --group icingaweb2;

Fatal error: Uncaught Error: Class "ipl\I18n\GettextTranslator" not found in /nix/store/lznpzq2yxqjiaaksrlxw267xr469sh1h-icingaweb2-2.12.2/library/Icinga/Application/ApplicationBootstrap.php:676
Stack trace:
#0 /nix/store/lznpzq2yxqjiaaksrlxw267xr469sh1h-icingaweb2-2.12.2/library/Icinga/Application/Cli.php(44): Icinga\Application\ApplicationBootstrap->prepareInternationalization()
#1 /nix/store/lznpzq2yxqjiaaksrlxw267xr469sh1h-icingaweb2-2.12.2/library/Icinga/Application/ApplicationBootstrap.php(388): Icinga\Application\Cli->bootstrap()
#2 /nix/store/lznpzq2yxqjiaaksrlxw267xr469sh1h-icingaweb2-2.12.2/bin/.icingacli-wrapped(7): Icinga\Application\ApplicationBootstrap::start()
#3 {main}
  thrown in /nix/store/lznpzq2yxqjiaaksrlxw267xr469sh1h-icingaweb2-2.12.2/library/Icinga/Application/ApplicationBootstrap.php on line 676
```

### Steps to reproduce

1. Switch to NixOS config below
2. Open Icinga Web in browser
3. Follow instructions:
    * web-based setup-wizard
    * /nix/store/*-icingaweb2-2.12.2/bin/icingacli setup config directory --group icingaweb2

### NixOS config

Important stuff only:

```
{ pkgs, ... }: {
  networking.firewall.enable = false;
  services.icingaweb2.enable = true;
}
```

Full config ex. host name and SSH key:

```
{ pkgs, ... }: {
  imports = [
    ./hardware-configuration.nix
  ];

  boot.tmp.cleanOnBoot = true;
  zramSwap.enable = true;
  services.openssh.enable = true;
  system.stateVersion = "23.11";

  environment.systemPackages = (with pkgs; [ htop tmux vim ]);

  services.mysql = {
    enable = true;
    package = pkgs.mariadb;
    initialDatabases = [
      {
        name = "iw2";
        schema = "${pkgs.icingaweb2}/share/schema/mysql.schema.sql";
      }
    ];
    ensureUsers = [
      {
        name = "icingaweb2";
        ensurePermissions."iw2.*" = "ALL PRIVILEGES";
      }
    ];
  };

  nixpkgs.overlays = [
    (_: prev: { icingaweb2 = prev.icingaweb2.overrideAttrs (old: {
      installPhase = old.installPhase + "\ncp -ra schema $out/share";
    }); })
  ];

  networking.firewall.enable = false;
  services.icingaweb2.enable = true;
}
```

### Expected behaviour

`icingacli setup config directory` prints a success message about the created config directory.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I know that this is not the NixOS way of configuring things. I just want the setup wizard to generate config for me which I can then deploy in a more NixOS manner.

### System metadata

this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/dh9szsq14j2w2dx7pn219n27gwq7w3dn-stdenv-linux
copying path '/nix/store/dh9szsq14j2w2dx7pn219n27gwq7w3dn-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 25.05 (Warbler), 25.05beta750629.a79cfe0ebd24`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/0il3ay315ca17pswq5f145p935iqqj7g-nixos/nixos`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/380864
