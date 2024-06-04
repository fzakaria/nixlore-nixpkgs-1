From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/onlyoffice: add extraConfig
Date: Tue, 04 Jun 2024 15:37:32 +0000
Message-ID: <317225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317225
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am unable to edit the `/run/onlyoffice/config/default.json` file to configure onlyoffice documentserver through nix parameters.
And if I edit it manually, it is overwritten on each reboot.

### Steps To Reproduce
Steps to reproduce the behavior:
1. enable onlyoffice document server `services.onlyoffice = {enable = true; hostname = "localhost";};`
2. echo  `/run/onlyoffice/config/default.json`
3. reboot
4. the modification in default.json disappear

### Expected behavior
Being able to configure the default.json file directly in the service config.
It is a json file, so maybe it is possible to just set any parameters from the nix config to the json file with a simple conversion from nix to json.

### Additional context
In my case, I need to modify these values : 
```json
      "request-filtering-agent": {
        "allowPrivateIPAddress": true,
        "allowMetaIPAddress": false
      },
```

### Notify maintainers

@SuperSandro2000 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.05 (Uakari), 24.05.20240531.805a384`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `not found`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/317225
