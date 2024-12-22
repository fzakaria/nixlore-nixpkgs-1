From: "MatthiasvB" <MatthiasvB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow extending unitConfig for restic backups
Date: Sun, 22 Dec 2024 12:34:02 +0000
Message-ID: <367359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367359
X-GitHub-Login: MatthiasvB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the feature request

I need additional config that isn't directly configurable on the systemd unit that the restic module produces

## Current behavior

1. I want to configure jobs to run on backup success and failure
2. There is no way to configure that
3. I have to infer the name of the systemd service that my restic config creates an extend that manually. This is hard to read and subject to breakage because it makes assumptions about module internals

Currently I use
```nix
usersToResticNotificationConnector = {
   # list of all users for which this type of backup is running
    users, # [ { name, ... } ] where name is string
    # function that knows how the restic module names its systemd services
    userToResticServiceName, # name: "restic-backups-${name}-backupId" assuming I have `services.restic.backups."${name}-backupId"` configured
    ...
  }:
    builtins.listToAttrs (map (
        {name, ...}: let
          resticServiceName = userToResticServiceName name;
        in {
          # Extend the systemd service defined by the restic nixos module
          name = resticServiceName;
          value = {
            unitConfig = {
              OnFailure = "${resticServiceName}-notify-failure.service";
              OnSuccess = "${resticServiceName}-notify-success.service";
            };
          };
        }
      )
      users);
```
## Desired behavior

I can configure `services.restic.backups.<name>.unitConfig` in a similar way that I can already configure `services.restic.backups.<name>.timerConfig`

## Notify maintainers

@Stunkymonkey @Mic92 @jerith666

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367359
