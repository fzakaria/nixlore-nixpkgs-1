From: "chrisgtech" <chrisgtech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zabbix.web: PHP errors show on web interface
Date: Tue, 17 Jun 2025 15:07:57 +0000
Message-ID: <417572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417572
X-GitHub-Login: chrisgtech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

After upgrading to 25.05, zabbix.web web interface is showing PHP errors. Each individual section of the web interface shows a box with an error in it. The errors can be dismissed but they continue to show every time a page is refreshed. From some googling, it looks like maybe an incompatible PHP version is being used. I'm not hosting anything else on this server so I don't think it would be related to any incompatibilities between packages. I also verified that this happens on a different 25.05 server if I copy over the same Zabbix config lines.

### Steps to reproduce

I'm using this setup in configuration.nix. I verified that this happens on a fresh Zabbix install with no previous db from an earlier version:

```
  # LetsEncrypt
  security.acme = {
    acceptTerms = true;
    defaults.email = "example@example.com";
    defaults.dnsResolver = "1.1.1.1:53";
    certs."${config.networking.hostName}.example.com" = {
      dnsProvider = "someprovider";
      credentialsFile = "somefile";
    };
  };
  # Zabbix Server
  services.zabbixServer.enable = true;
  services.zabbixWeb = {
    enable = true;
    virtualHost = {
      hostName = "${config.networking.hostName}.example.com";
      adminAddr = "example@example.com";
      addSSL = true;
      useACMEHost = "${config.networking.hostName}.example.com";
    };
  };
  users.users.wwwrun.extraGroups = ["acme"];
```

### Expected behaviour

Web interface should show normal interface without errors

### Screenshots

_No response_

### Relevant log output

```console
This error shows in various places on the web interface:

session_set_save_handler(): Providing individual callbacks instead of an object implementing SessionHandlerInterface is deprecated [zabbix.php:22 → require_once() → ZBase->run() → ZBase->authenticateUser() → CCookieSession->__construct() → session_set_save_handler() in include/classes/core/CCookieSession.php:44]
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.11-8-pve, NixOS, 25.05 (Warbler), 25.05.804113.6c64dabd3aa8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"home-manager-25.05.tar.gz, nixos-25.05"`
 - nixpkgs: `/nix/store/s8xy39429qidvbjx7g2vlipx3a8hz0fh-nixos-25.05/nixos`

### Notify maintainers

@bstanderline 
@mmahut

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/417572
