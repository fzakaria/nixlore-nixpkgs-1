From: "oliverpool" <oliverpool@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: netdata: sensors requires additional configuration
Date: Sat, 25 Jan 2025 20:28:24 +0000
Message-ID: <376795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376795
X-GitHub-Login: oliverpool
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

The [sensors](https://github.com/netdata/netdata/tree/v1.47/src/go/plugin/go.d/modules/sensors) collector runs `/usr/bin/sensors` for netdata 1.47 (seems to change in the next versions), which obviously fails in nixos.

This means that no temperature can be monitored by netdata.

### Steps to reproduce

- `services.netdata.enable = true;`
- visit the webpage on port 19999
- check that the Sensors section is missing

###  🚧  Workaround: adjust the `sensors.conf` file ✅
```
  services.netdata = {
    enable = true;
    configDir."go.d/sensors.conf" = pkgs.writeText "sensors.conf" ''
      jobs:
        - name: sensors
          binary_path: ${pkgs.lm_sensors}/bin/sensors
    '';
  };
```



### Expected behaviour

Have a sensor section

### Screenshots

With the workaround:
![Image](https://github.com/user-attachments/assets/f46f2235-50f1-4e5c-bf25-20c54a512762)

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.71, NixOS, 24.11 (Vicuna), 24.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/376795
