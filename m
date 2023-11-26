From: "caldwell" <caldwell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/telegraf: Missing path for `smartctl` (from the `smartmontools` package)
Date: Sun, 26 Nov 2023 18:53:31 +0000
Message-ID: <270225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270225
X-GitHub-Login: caldwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I added the `smart` input plugin to telegraf in nixos:
```nix
  services.telegraf.enable = true;
  services.telegraf.extraConfig = {
    outputs = {
      ...snip...
    };
    inputs = {
      cpu = { };
      disk = { };
      diskio = { };
      kernel = { };
      mem = { };
      processes = { };
      smart = { };
      swap = { };
      system = { };
      net = { };
    };
  };
```

The telegraf systemd service fails to start, giving this error in the journal:
```
Nov 26 09:18:43 la telegraf[2404903]: 2023-11-26T17:18:43Z E! [telegraf] Error running agent: could not initialize input inputs.smart: smartctl not found: verify that smartctl is installed and it is in your PATH (or specified in config): provided path does not exist: []
Nov 26 09:18:43 la systemd[1]: telegraf.service: Main process exited, code=exited, status=1/FAILURE
Nov 26 09:18:43 la systemd[1]: telegraf.service: Failed with result 'exit-code'.
Nov 26 09:18:43 la systemd[1]: telegraf.service: Scheduled restart job, restart counter is at 5.
Nov 26 09:18:43 la systemd[1]: Stopped Telegraf Agent.
Nov 26 09:18:43 la systemd[1]: telegraf.service: Start request repeated too quickly.
Nov 26 09:18:43 la systemd[1]: telegraf.service: Failed with result 'exit-code'.
Nov 26 09:18:43 la systemd[1]: Failed to start Telegraf Agent.
```

It appears as if the path is not being set up right when `smart` is enabled.

I found [this discussion](https://discourse.nixos.org/t/telegraf-does-not-find-pgrep-is-it-packaged-wrongly/33381/4) and was able adapt the workaround mentioned there:

```nix
  systemd.services.telegraf.path = with pkgs; [
    smartmontools
  ];
```

### Expected behavior
It would be nicer if it automatically added the path when the user enables the `smart` input plugin. Something like #256928.

### Notify maintainers
@mic92 @roblabla @timstott @zowoq

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.113, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/270225
