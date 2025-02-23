From: "shishkin" <shishkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/vaultwarden: systemd hardening breaks sendmail integration
Date: Sun, 23 Feb 2025 15:16:38 +0000
Message-ID: <384535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384535
X-GitHub-Login: shishkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Vaultwarden [systemd hardening](https://github.com/NixOS/nixpkgs/commit/be53df7236663eda1fc4fed4461813289872745c) prevents the service to properly call security-wrapped sendmail.

### Steps to reproduce

Install local MTA like nullmailer with sendmail:

```nix
  services.nullmailer = {
    enable = true;
    setSendmail = true;
    remotesFile = remotesFile;
    config = {
      me = domain;
      defaulthost = domain;
      defaultdomain = domain;
      allmailfrom = admin;
      adminaddr = admin;
    };
  };
```

Install vaultwarden with sendmail support:

```nix
  services.vaultwarden = {
    enable = true;
    environmentFile = environmentFile;
    config = {
      DOMAIN = domain;
      SIGNUPS_ALLOWED = false;
      ROCKET_ADDRESS = "127.0.0.1";
      ROCKET_PORT = port;
      SMTP_FROM = smtpFrom;
      USE_SENDMAIL = true;
      SENDMAIL_COMMAND = "${config.security.wrapperDir}/sendmail";
    };
  };

  users.users.vaultwarden.extraGroups = [ "nullmailer" ];


  systemd.services.vaultwarden = {
    serviceConfig = {
      RestrictAddressFamilies = [
        "AF_LOCAL"
        "AF_NETLINK"
      ];
      ReadWritePaths = [ "/var/spool/nullmailer/" ];
    };
  };
```

Vaultwarden reports mail sending a success but emails are stuck in `/var/spool/nullmailer/queue/` with vaultwarden's ownership and nullmailer is not able to read them.

### Expected behaviour

Emails should "just work" or at least user should see instructions how to configure vaultwarden properly. 

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Overriding these three systemd hardening parameters fixes the issue:

```nix
  systemd.services.vaultwarden = {
    serviceConfig = {
      NoNewPrivileges = lib.mkForce false;
      PrivateUsers = lib.mkForce false;
      SystemCallFilter = lib.mkForce [ "@system-service" ]; # remove ~@privileged
    };
  };
```

I suggest to make these three parameters conditional on vaultwarden's `USE_SENDMAIL` config option.

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.51, NixOS, 25.05 (Warbler), 25.05.20250213.1128e89`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-23.11, nixos-hardware"`
 - nixpkgs: `/nix/store/56m82shl5xdjl0s54licn6davvpj12as-source`

### Notify maintainers

@dotlambda, @SuperSandro2000 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/384535
