From: "gerrydoro" <gerrydoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cockpit: sscg command not found
Date: Sat, 24 May 2025 22:53:56 +0000
Message-ID: <410653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410653
X-GitHub-Login: gerrydoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

After upgrading to NixOS 25.05 I cannot anymore access Cockpit webpage because of a "connection error"
If I look at the `journalctl` as suggested by the error page, it looks like `sscg` packages cannot be found.
I also tried to add the following to my `configuration.nix`, but without results:

```nix
  environment.systemPackages = with pkgs; [
    sscg
  ];
```

### Steps to reproduce

1. Build your NixOS 25.05 system with the following config:

```nix
{ pkgs, ... }:
{
  # Cockpit
  services.cockpit = {
    enable = true;
    port = 9090;
  };

  services.caddy = {
    virtualHosts."https://cockpit.mycool.domain" = {
      extraConfig = ''
        reverse_proxy http://localhost:9090

        tls /var/lib/acme/mycool.domain/cert.pem /var/lib/acme/mycool.domain/key.pem {
          protocols tls1.3
        }
      '';
    };
  };
}
```

2. Try to access the Cockpit web interface at the designated address.

### Expected behaviour

The Cockpit web interface is accessible and working

### Screenshots

![Image](https://github.com/user-attachments/assets/e52cf498-70ab-4c2b-b75e-4b944fe025fe)

### Relevant log output

```console
Feb 14 10:43:46 ASUS systemd[1]: Started Cockpit Web Service.
Feb 14 10:43:45 ASUS cockpit-certificate-ensure[1377111]: -----
Feb 14 10:43:45 ASUS cockpit-certificate-ensure[1377111]: ............+.+.........+..+...+....+.....+.......+.....+++++++++++++++++++++++++++++++++++++++*..+...+......+...+..........+..+.+...+.....+.......+.................+......+.......+.....+....++++++>
Feb 14 10:43:45 ASUS cockpit-certificate-ensure[1377111]: .+.+...+......+..............+....+...+..+......+....+..+...+.......+.........+..+.........+.+..+...+.......+++++++++++++++++++++++++++++++++++++++*...+..+++++++++++++++++++++++++++++++++++++++*...>
Feb 14 10:43:45 ASUS cockpit-certificate-ensure[1377110]: /nix/store/x5byazzgprabsxmn7r32cp5fljz2fxgf-cockpit-331/libexec/.cockpit-certificate-helper-wrapped: line 31: sscg: command not found
Feb 14 10:43:45 ASUS systemd[1]: Starting Cockpit Web Service...
Feb 13 18:48:21 ASUS systemd[1]: cockpit.service: Consumed 2.252s CPU time, 3.3M memory peak, 100K read from disk.
Feb 13 18:48:21 ASUS systemd[1]: cockpit.service: Deactivated successfully.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.802216.55d1f923c480`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05, nixos-unstable"`
 - nixpkgs: `/nix/store/5zf6dmmp2pqg6dyjr32yb6gldnhg13rv-nixos-25.05/nixos`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/410653
