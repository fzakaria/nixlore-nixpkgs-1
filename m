From: "joakimlemb" <joakimlemb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services.opensnitch.rules: Missing RFC3339 timestamp
Date: Sun, 04 May 2025 13:05:53 +0000
Message-ID: <404113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404113
X-GitHub-Login: joakimlemb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Rules created with "services.opensnitch.rules" is missing RFC3339 timestamp.
This is logged as a warning by Opensnitch and is quickly filling up the journald logs

### Steps to reproduce

My opensnitch.nix config:
```{
  lib,
  config,
  pkgs,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    opensnitch
    opensnitch-ui
  ];

  services.opensnitch = {
    enable = true;
    rules = {
      systemd-timesyncd = {
        name = "systemd-timesyncd";
        enabled = true;
        action = "allow";
        duration = "always";
        operator = {
          type = "simple";
          sensitive = false;
          operand = "process.path";
          data = "${lib.getBin pkgs.systemd}/lib/systemd/systemd-timesyncd";
        };
      };
      nsncd = {
        name = "nsncd";
        enabled = true;
        action = "allow";
        duration = "always";
        operator = {
          type = "simple";
          sensitive = false;
          operand = "process.path";
          data = "${lib.getBin pkgs.nsncd}/bin/nsncd";
        };
      };
      cloudflare-warp = {
        name = "cloudflare-warp";
        enabled = true;
        action = "allow";
        duration = "always";
        operator = {
          type = "simple";
          sensitive = false;
          operand = "process.path";
          data = "${lib.getBin pkgs.cloudflare-warp}/bin/.warp-svc-wrapped";
        };
      };
      firefox = {
        name = "firefox-esr";
        enabled = true;
        action = "allow";
        duration = "always";
        operator = {
          type = "list";
          operand = "list";
          list = [
            {
              type = "regexp";
              operand = "process.path";
              #data = "${lib.getBin pkgs.firefox-esr}/lib/firefox/firefox"; # Does not fetch correct path, workaround below with (unsafe) regex
              data = "^(\/nix\/store\/.*firefox.*esr\/lib\/firefox\/firefox)$";
            }
          ];
        };
      };
      vscode = {
        name = "vscode";
        enabled = true;
        action = "allow";
        duration = "always";
        operator = {
          type = "list";
          operand = "list";
          list = [
            {
              type = "simple";
              operand = "process.path";
              data = "${lib.getBin pkgs.vscode}/lib/vscode/code";
            }
            {
              type = "regexp";
              operand = "dest.host";
              data = "(.*\.visualstudio\.com|.*\.vscode-cdn\.net|.*\.vscode-unpkg\.net)";
            }
          ];
        };
      };
    };
  };

}
```


### Expected behaviour

Incldue a valid timestamp

### Screenshots

_No response_

### Relevant log output

```console
mai 04 14:54:23 nixos opensnitchd[27750]: [2025-05-04 12:54:23]  WAR  using current time instead: 0001-01-01 00:00:00 +0000 UTC
mai 04 14:54:23 nixos opensnitchd[27750]: [2025-05-04 12:54:23]  WAR  Error parsing rule Created date (it should be in RFC3339 format): parsing time "" as "2006-01-02T15:04:05Z07:00": cannot parse "" as "2006"  (nsncd)
mai 04 14:54:23 nixos opensnitchd[27750]: [2025-05-04 12:54:23]  WAR  using current time instead: 0001-01-01 00:00:00 +0000 UTC
mai 04 14:54:23 nixos opensnitchd[27750]: [2025-05-04 12:54:23]  WAR  Error parsing rule Created date (it should be in RFC3339 format): parsing time "" as "2006-01-02T15:04:05Z07:00": cannot parse "" as "2006"  (cifs-mount)
mai 04 14:54:23 nixos opensnitchd[27750]: [2025-05-04 12:54:23]  WAR  using current time instead: 0001-01-01 00:00:00 +0000 UTC
mai 04 14:54:23 nixos opensnitchd[27750]: [2025-05-04 12:54:23]  WAR  Error parsing rule Created date (it should be in RFC3339 format): parsing time "" as "2006-01-02T15:04:05Z07:00": cannot parse "" as "2006"  (cloudflare-warp)
mai 04 14:54:23 nixos opensnitchd[27750]: [2025-05-04 12:54:23]  WAR  using current time instead: 0001-01-01 00:00:00 +0000 UTC
mai 04 14:54:24 nixos opensnitchd[27750]: [2025-05-04 12:54:24]  WAR  Error parsing rule Created date (it should be in RFC3339 format): parsing time "" as "2006-01-02T15:04:05Z07:00": cannot parse "" as "2006"  (nsncd)
mai 04 14:54:24 nixos opensnitchd[27750]: [2025-05-04 12:54:24]  WAR  using current time instead: 0001-01-01 00:00:00 +0000 UTC
mai 04 14:54:24 nixos opensnitchd[27750]: [2025-05-04 12:54:24]  WAR  Error parsing rule Created date (it should be in RFC3339 format): parsing time "" as "2006-01-02T15:04:05Z07:00": cannot parse "" as "2006"  (firefox-esr)
mai 04 14:54:24 nixos opensnitchd[27750]: [2025-05-04 12:54:24]  WAR  using current time instead: 0001-01-01 00:00:00 +0000 UTC
mai 04 14:54:25 nixos opensnitchd[27750]: [2025-05-04 12:54:25]  WAR  Error parsing rule Created date (it should be in RFC3339 format): parsing time "" as "2006-01-02T15:04:05Z07:00": cannot parse "" as "2006"  (nsncd)
mai 04 14:54:25 nixos opensnitchd[27750]: [2025-05-04 12:54:25]  WAR  using current time instead: 0001-01-01 00:00:00 +0000 UTC
mai 04 14:54:25 nixos opensnitchd[27750]: [2025-05-04 12:54:25]  WAR  Error parsing rule Created date (it should be in RFC3339 format): parsing time "" as "2006-01-02T15:04:05Z07:00": cannot parse "" as "2006"  (firefox-esr)
mai 04 14:54:25 nixos opensnitchd[27750]: [2025-05-04 12:54:25]  WAR  using current time instead: 0001-01-01 00:00:00 +0000 UTC
mai 04 14:54:26 nixos opensnitchd[27750]: [2025-05-04 12:54:26]  WAR  Error parsing rule Created date (it should be in RFC3339 format): parsing time "" as "2006-01-02T15:04:05Z07:00": cannot parse "" as "2006"  (nsncd)
mai 04 14:54:26 nixos opensnitchd[27750]: [2025-05-04 12:54:26]  WAR  using current time instead: 0001-01-01 00:00:00 +0000 UTC
mai 04 14:54:26 nixos opensnitchd[27750]: [2025-05-04 12:54:26]  WAR  Error parsing rule Created date (it should be in RFC3339 format): parsing time "" as "2006-01-02T15:04:05Z07:00": cannot parse "" as "2006"  (firefox-esr)
mai 04 14:54:26 nixos opensnitchd[27750]: [2025-05-04 12:54:26]  WAR  using current time instead: 0001-01-01 00:00:00 +0000 UTC
```

### Additional context

_No response_

### System metadata

```
[nix-shell:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.25, NixOS, 25.05 (Warbler), 25.05.20250503.7a2622e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/98q2jb2kbgvgjrn1s3bp874b2fgaz25y-source`

```

### Notify maintainers

@onny 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/404113
