From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grocy: can't set all settings declaratively
Date: Sat, 11 Nov 2023 13:16:13 +0000
Message-ID: <266852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266852
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Here's a list of all settings that grocy has: https://github.com/grocy/grocy/blob/master/config-dist.php

During installation, [the user is expected to copy `config-dist.php` into `data/config.php`](https://github.com/grocy/grocy#how-to-install). The NixOS module doesn't include all the settings listed in `config-dist.php`, nor does it have other defaults. [Their docker](https://github.com/grocy/grocy-docker/blob/e7b43bf31ecec8b544f730b55b18d1f50597e888/Containerfile-backend#L63) does this as well.

I haven't actually set up grocy yet because I needed to change non-listed settings (`BASE_URL` and `BASE_PATH`).

### Expected behavior

There are three ways to override the settings, and they are outlined in `conf-dist.php`
```
// Settings can also be overwritten in two ways:
//
// First priority:
// A .txt file with the same name as the setting in /data/settingoverrides
// the content of the file is used as the setting value
//
// Second priority:
// An environment variable with the same name as the setting and prefix "GROCY_"
// so for example "GROCY_BASE_URL"
//
// Third priority:
// The settings defined here below
```
So, in theory, we could copy `config-dist.php`, and use one of the ways to override for customizing the settings, and preferably in a generated fashion so future configurations can be set without intervention.

### Additional context
These are the only settings that are currently available to NixOS, though it is possible to edit the files imperatively to add more options.

https://github.com/NixOS/nixpkgs/blob/04ba0883815d54efa12dba5b9fea7834b9962cf3/nixos/modules/services/web-apps/grocy.nix#L97-L103

### Notify maintainers
@Ma27

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266852
