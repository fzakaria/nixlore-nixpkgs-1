From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/navidrome: error: attribute 'Port' missing
Date: Sat, 18 May 2024 22:21:10 +0000
Message-ID: <312749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312749
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Evaluation failure when setting `services.navidrome.settings.*` and `services.navidrome.openfirewall = true`.
Moreover setting any `services.navidrome.settings.*` will "remove" the default values for `services.navidrome.settings.Address` and `services.navidrome.settings.Port`

### Steps To Reproduce
1. Build your system with these options:
```nix
  services.navidrome = {
    enable = true;
    openFirewall = true;
    settings = {
      BaseUrl = "/navidrome";
    };
  };
```
2. Observe the failure:
```
       error: attribute 'Port' missing

       at /nix/store/0aavdx9m5ms1cj5pb1dx0brbrbigy8ij-source/nixos/modules/services/audio/navidrome.nix:135:69:

          134|
          135|       networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.settings.Port ];
             |                                                                     ^
          136|     };
```
### Expected behavior
System builds, firewall is opened for the default 4533 port.

### Additional context
This bug happens because the [default value is defined for settings as a whole](https://github.com/nixos/nixpkgs/blob/4a6b83b05df1a8bd7d99095ec4b4d271f2956b64/nixos/modules/services/audio/navidrome.nix#L24-L27) rather than for each individual setting.

### Notify maintainers
@nu-nu-ko

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.63, NixOS, 24.05 (Uakari), 24.05.20240517.4a6b83b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-23.11.1115.5de0b32be6e8"`
 - nixpkgs: `/nix/store/0aavdx9m5ms1cj5pb1dx0brbrbigy8ij-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312749
