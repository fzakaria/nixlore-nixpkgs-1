From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: open-webui: get_all_models:responses() [None]
Date: Mon, 30 Sep 2024 14:52:42 +0000
Message-ID: <345525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345525
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When using external model, It always get an empty models list from get_all_models().

I tried a huge range of versions of open-webui (from 0.3.21 to 0.3.30) in nixpkgs, with `/var/lib/open-webui` cleared each time, all have this issue.

I'm not sure whether this is nixos specific or not, so dup it here and upstream: https://github.com/open-webui/open-webui/discussions/5814

### Steps To Reproduce

Config:
```nix
{ lib, config, ... }:
  config = {
    services.open-webui = {
      enable = true;
      host = "0.0.0.0";
      port = 5090;
      environment = {
        DEFAULT_LOCALE = "zh-CN";
        ENABLE_OLLAMA_API = "False";

        ENABLE_OPENAI_API = "True";
        OPENAI_API_BASE_URLS = builtins.concatStringsSep ";" [
          "https://api.deepseek.com"
        ];
        OPENAI_API_KEYS = builtins.concatStringsSep ";" [
          "sk-xxx"
        ];
        DEFAULT_MODELS = "deepseek-chat";
      };
    };

    systemd.services.open-webui = {
      serviceConfig = {
        Restart = "on-failure";
        RestartSec = "2s";
        #LimitCORE = "10M";
      };
    };
  };
}
```
Operations:
```shell
systemctl stop open-webui
mv /var/lib/private/open-webui   /var/lib/private/open-webui.bak
systemctl start open-webui

journalctl -u open-webui.service | rg get_all_models -C 3
```
### Expected behavior

The external models are loaded correctly.

### Screenshots

The log:

![image](https://github.com/user-attachments/assets/86bfeaa8-c1b8-492f-ac1e-89fb822a7a44)

The record that I have tried many version a lot of times:

![image](https://github.com/user-attachments/assets/9cf1a5b7-16be-4ca2-893e-b8325ec0725c)

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
- host os: `Linux 6.10.7-zen1, NixOS, 24.11 (Vicuna), 24.11.20240914.6ca042d`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.24.6`
- nixpkgs: `/nix/store/fpivx4sjcp2vk4rp9nhliln5cwcp3kc6-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345525
