From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: home-assistant: scripts like check_config can't see dependencies
Date: Mon, 27 May 2024 23:31:51 +0000
Message-ID: <315207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315207
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
There are a few "scripts" like check_config that home-assistant uses for various things, like [checking configuration](https://www.home-assistant.io/common-tasks/core/#configuration-check). However, for reasons I don't understand these scripts can't find their dependencies.

### Steps To Reproduce
```nix
{ config, ... }: {
  services.home-assistant.enable = true;
  services.home-assistant.extraPackages = (pypkgs: [ pypkgs.colorlog ]); # The bug shows up without this, but this is to show that the "obvious" solution doesn't work
  environment.systemPackages = [ config.services.home-assistant.package ];
}
```

Make sure `home-assistant.service` runs at least once (to create config dir and such) and then run `sudo -u hass hass --script check_config --config /var/lib/hass`

### Expected behavior
Script is run with no errors

### Screenshots
```console
$ sudo -u hass hass --script check_config --config /var/lib/hass
INFO:homeassistant.util.package:Attempting install of colorlog==6.8.2
ERROR:homeassistant.util.package:Unable to install package colorlog==6.8.2: /nix/store/c7ycrgwv039nqglbif98yggx211sdbcl-python3-3.12.3/bin/python3.12: No module named pip
Aborting script, could not install dependency colorlog==6.8.2
```

### Additional context
Make sure to try it with colorlog [patched out](https://gist.github.com/shelvacu/282abea848d103818a20b379c1846fed) to get a different error; The problem here isn't (just) because check_config has its own special-snowflake dependency.

You can see the relevant code in home-assistant [here](https://github.com/home-assistant/core/tree/dev/homeassistant/scripts)

### Notify maintainers
@fabaff @mweinelt @Mic92 

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.28, NixOS, 24.11 (Vicuña), 24.11.20240527.757873b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/wdzzqava3vnz11v6wa7k3gyxg7m1myrg-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315207
