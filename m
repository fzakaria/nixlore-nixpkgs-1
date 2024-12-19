From: "Quackification" <Quackification@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: keyd.service
Date: Thu, 19 Dec 2024 20:59:58 +0000
Message-ID: <366631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366631
X-GitHub-Login: Quackification
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

Put this in your configuration.nix on 24.11. I just copied from the wiki, the contents of 'settings' do not matter for this error.
```
services.keyd = {
  enable=true;
    keyboards = {
      default = {
        ids = [ "*" ]; # what goes into the [id] section, here we select all keyboards
        # Everything but the ID section:
        settings = {
          # The main layer, if you choose to declare it in Nix
          main = {
            capslock = "layer(control)"; # you might need to also enclose the key in quotes if it contains non-alphabetical symbols
          };
          otherlayer = {};
        };
        extraConfig = ''
          # put here any extra-config, e.g. you can copy/paste here directly a configuration, just remove the ids part
        '';
      };
    };
  };
```

## Build log

Keyd does not work or start. systemctl status returns
```
× keyd.service - Keyd remapping daemon
     Loaded: loaded (/etc/systemd/system/keyd.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Thu 2024-12-19 12:53:09 PST; 22s ago
   Duration: 42ms
 Invocation: a68a2b36e1f74782a703ef5d4aeabd0b
       Docs: man:keyd(1)
    Process: 8475 ExecStart=/nix/store/xxl563ca7vgnwn02n39i282vgdrmkmrs-keyd-2.5.0/bin/keyd (code=exited, status=255/EXCEPTION)
   Main PID: 8475 (code=exited, status=255/EXCEPTION)

Dec 19 12:53:09 nixos systemd[1]: keyd.service: Scheduled restart job, restart counter is at 5.
Dec 19 12:53:09 nixos systemd[1]: keyd.service: Start request repeated too quickly.
Dec 19 12:53:09 nixos systemd[1]: keyd.service: Failed with result 'exit-code'.
Dec 19 12:53:09 nixos systemd[1]: Failed to start Keyd remapping daemon.

```

## Metadata

copying path '/nix/store/m1p78gqlc0pw3sdbz3rdhklzm0g26g96-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.5, NixOS, 24.11 (Vicuna), 24.11.20241216.3945713`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/wj2qla569hnxwqfc26imv5hqbxc1rc27-source`


## Notify maintainers
@alfarelcynthesis 
Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/366631
