From: "leahneukirchen" <leahneukirchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spiped module: error in default configuration
Date: Thu, 25 Apr 2024 14:42:54 +0000
Message-ID: <306789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306789
X-GitHub-Login: leahneukirchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The module `services/networking/spiped.nix` does not work in the default configuration, because the `preStart` script is broken.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use spiped, e.g.

```
  services.spiped = {
    enable = true;
    config = {
      myservice = {
        keyfile = "/run/secrets/myservice.key";
        encrypt = true;
        source = "[127.0.0.1]:4445";
        target = "[169.254.42.42]:5445";
      };
    };
  };

```

2. The service fails to start, the `preStart` script fails because the directory `/var/lib/spiped` is empty, and thus the command `chown spiped:spiped *` fails because `*` doesn't expand in an empty directory.

### Expected behavior

The service should start successfully as the configuration is complete.

### Additional context

It is not clear to me what the `/var/lib/spiped` directory is good for: spiped doesn't create any files by default (except the pidfile, which NixOS doesn't use).

Furthermore, the directory could be created with correct permissions in the tmpfile rule already?

A simple fix would be to use `.` instead of `*` here, if one wants to keep around the same semantics.

### Notify maintainers

@thoughtpolice 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.77, NixOS, 23.11 (Tapir), 23.11.20240211.809cca7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-22.05.3300.82379884b2e"`
 - nixpkgs: `/nix/store/684dgr65n8li4pnfirls96jigyhvb9rq-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306789
